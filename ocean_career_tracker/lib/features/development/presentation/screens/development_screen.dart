import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/development_controller.dart';
import '../widgets/development_activity_card.dart';
import '../widgets/development_stats_widget.dart';
import '../widgets/category_progress_widget.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_button.dart';
import '../../../../core/widgets/ocean_card.dart';

class DevelopmentScreen extends GetView<DevelopmentController> {
  const DevelopmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: AppBar(
        title: const Text('Development'),
        backgroundColor: OceanColors.navy,
        foregroundColor: OceanColors.white,
        elevation: 0,
      ),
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
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddActivityDialog,
        backgroundColor: OceanColors.teal,
        child: const Icon(Icons.add, color: OceanColors.white),
      ),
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
              style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              controller.error ?? 'Unknown error occurred',
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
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
          // Development Statistics
          AnimatedListItem(
            index: 0,
            child: DevelopmentStatsWidget(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Category Progress Cards
          AnimatedListItem(
            index: 1,
            child: _buildCategoryProgressSection(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Category Filter Tabs
          AnimatedListItem(
            index: 2,
            child: _buildCategoryTabs(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Activities List
          AnimatedListItem(
            index: 3,
            child: _buildActivitiesList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Progress by Category',
          style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
            color: OceanColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: CategoryProgressWidget(
                category: 'Backend',
                progress: controller.getCategoryProgress('Backend'),
                activityCount: controller.getCategoryActivityCount('Backend'),
                hoursSpent: controller.getCategoryHoursSpent('Backend'),
                color: OceanColors.teal,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: CategoryProgressWidget(
                category: 'Frontend',
                progress: controller.getCategoryProgress('Frontend'),
                activityCount: controller.getCategoryActivityCount('Frontend'),
                hoursSpent: controller.getCategoryHoursSpent('Frontend'),
                color: OceanColors.aqua,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: CategoryProgressWidget(
                category: 'Android',
                progress: controller.getCategoryProgress('Android'),
                activityCount: controller.getCategoryActivityCount('Android'),
                hoursSpent: controller.getCategoryHoursSpent('Android'),
                color: OceanColors.mint,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryTabs() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter by Category',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(() => Wrap(
            spacing: AppSpacing.sm,
            children: ['All', ...controller.categoryOptions].map((category) {
              final isSelected = category == 'All' 
                  ? controller.selectedCategory == 'All'
                  : controller.selectedCategory == category;
              
              return FilterChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (_) {
                  controller.setSelectedCategory(category);
                },
                selectedColor: OceanColors.teal.withOpacity(0.2),
                checkmarkColor: OceanColors.teal,
              );
            }).toList(),
          )),
        ],
      ),
    );
  }

  Widget _buildActivitiesList() {
    return Obx(() {
      final filteredActivities = controller.selectedCategory == 'All'
          ? controller.activities
          : controller.getActivitiesByCategory(controller.selectedCategory);

      if (filteredActivities.isEmpty) {
        return _buildEmptyState();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.selectedCategory == 'All' 
                ? 'All Activities (${filteredActivities.length})'
                : '${controller.selectedCategory} Activities (${filteredActivities.length})',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...filteredActivities.asMap().entries.map((entry) {
            final index = entry.key;
            final activity = entry.value;
            return AnimatedListItem(
              index: index,
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: DevelopmentActivityCard(
                  activity: activity,
                  onTap: () => _showActivityDetails(activity),
                  onEdit: () => _showEditActivityDialog(activity),
                  onDelete: () => _showDeleteConfirmation(activity),
                ),
              ),
            );
          }).toList(),
        ],
      );
    });
  }

  Widget _buildEmptyState() {
    return OceanCard(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            Icon(
              Icons.code,
              size: 64,
              color: OceanColors.teal.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No development activities yet',
              style: Theme.of(Get.context!).textTheme.headlineMedium?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Start tracking your Backend, Frontend, and Android development activities!',
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                color: OceanColors.oceanBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OceanButton(
              text: 'Create First Activity',
              onPressed: _showAddActivityDialog,
            ),
          ],
        ),
      ),
    );
  }

  void _showActivityDetails(activity) {
    Get.snackbar(
      'Activity Details',
      'Details for ${activity.title}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _showAddActivityDialog() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final technologiesController = TextEditingController();
    final notesController = TextEditingController();
    final hoursController = TextEditingController();
    String selectedCategory = 'Backend';
    String selectedStatus = 'Not Started';
    double progress = 0.0;

    Get.dialog(
      AlertDialog(
        title: const Text('Create New Activity'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: controller.categoryOptions.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) selectedCategory = value;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Activity Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: controller.statusOptions.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) selectedStatus = value;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: technologiesController,
                decoration: const InputDecoration(
                  labelText: 'Technologies (comma separated)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: hoursController,
                decoration: const InputDecoration(
                  labelText: 'Hours Spent (optional)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final technologies = technologiesController.text
                  .split(',')
                  .map((tech) => tech.trim())
                  .where((tech) => tech.isNotEmpty)
                  .toList();

              final hoursSpent = hoursController.text.isEmpty 
                  ? null 
                  : int.tryParse(hoursController.text);

              controller.createActivity(
                category: selectedCategory,
                title: titleController.text,
                description: descriptionController.text,
                status: selectedStatus,
                progress: progress,
                technologies: technologies,
                notes: notesController.text.isEmpty ? null : notesController.text,
                hoursSpent: hoursSpent,
              );
              Get.back();
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _showEditActivityDialog(activity) {
    final titleController = TextEditingController(text: activity.title);
    final descriptionController = TextEditingController(text: activity.description);
    final technologiesController = TextEditingController(
      text: activity.technologies.join(', ')
    );
    final notesController = TextEditingController(text: activity.notes ?? '');
    final hoursController = TextEditingController(
      text: activity.hoursSpent?.toString() ?? ''
    );
    String selectedCategory = activity.category;
    String selectedStatus = activity.status;
    double progress = activity.progress;

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Activity'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: controller.categoryOptions.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) selectedCategory = value;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Activity Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: controller.statusOptions.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) selectedStatus = value;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Progress: ${(progress * 100).toInt()}%',
                style: Theme.of(Get.context!).textTheme.bodyMedium,
              ),
              Slider(
                value: progress,
                onChanged: (value) => progress = value,
                activeColor: OceanColors.teal,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: technologiesController,
                decoration: const InputDecoration(
                  labelText: 'Technologies (comma separated)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: hoursController,
                decoration: const InputDecoration(
                  labelText: 'Hours Spent (optional)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final technologies = technologiesController.text
                  .split(',')
                  .map((tech) => tech.trim())
                  .where((tech) => tech.isNotEmpty)
                  .toList();

              final hoursSpent = hoursController.text.isEmpty 
                  ? null 
                  : int.tryParse(hoursController.text);

              final updatedActivity = activity.copyWith(
                category: selectedCategory,
                title: titleController.text,
                description: descriptionController.text,
                status: selectedStatus,
                progress: progress,
                technologies: technologies,
                notes: notesController.text.isEmpty ? null : notesController.text,
                hoursSpent: hoursSpent,
              );

              controller.updateActivity(updatedActivity);
              Get.back();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(activity) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Activity'),
        content: Text('Are you sure you want to delete "${activity.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteActivity(activity.id);
              Get.back();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: OceanColors.coral,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}