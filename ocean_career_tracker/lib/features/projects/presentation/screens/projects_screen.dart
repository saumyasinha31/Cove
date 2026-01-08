import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/project_controller.dart';
import '../widgets/project_card.dart';
import '../widgets/project_stats_widget.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_button.dart';
import '../../../../core/widgets/ocean_card.dart';

class ProjectsScreen extends GetView<ProjectController> {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: AppBar(
        title: const Text('Projects'),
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
        onPressed: _showAddProjectDialog,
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
          // Project Statistics
          AnimatedListItem(
            index: 0,
            child: ProjectStatsWidget(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Status Filter Tabs
          AnimatedListItem(
            index: 1,
            child: _buildStatusTabs(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Projects List
          AnimatedListItem(
            index: 2,
            child: _buildProjectsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTabs() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter by Status',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(() => Wrap(
            spacing: AppSpacing.sm,
            children: ['All', ...controller.statusOptions].map((status) {
              final isSelected = status == 'All' 
                  ? controller.selectedStatus == 'All'
                  : controller.selectedStatus == status;
              
              return FilterChip(
                label: Text(status),
                selected: isSelected,
                onSelected: (_) {
                  controller.setSelectedStatus(status);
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

  Widget _buildProjectsList() {
    return Obx(() {
      final filteredProjects = controller.selectedStatus == 'All'
          ? controller.projects
          : controller.getProjectsByStatus(controller.selectedStatus);

      if (filteredProjects.isEmpty) {
        return _buildEmptyState();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.selectedStatus == 'All' 
                ? 'All Projects (${filteredProjects.length})'
                : '${controller.selectedStatus} Projects (${filteredProjects.length})',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...filteredProjects.asMap().entries.map((entry) {
            final index = entry.key;
            final project = entry.value;
            return AnimatedListItem(
              index: index,
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: ProjectCard(
                  project: project,
                  onTap: () => _showProjectDetails(project),
                  onEdit: () => _showEditProjectDialog(project),
                  onDelete: () => _showDeleteConfirmation(project),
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
              Icons.folder_open,
              size: 64,
              color: OceanColors.teal.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No projects yet',
              style: Theme.of(Get.context!).textTheme.headlineMedium?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Start creating projects to track your development journey!',
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                color: OceanColors.oceanBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OceanButton(
              text: 'Create First Project',
              onPressed: _showAddProjectDialog,
            ),
          ],
        ),
      ),
    );
  }

  void _showProjectDetails(project) {
    // TODO: Navigate to project details screen
    Get.snackbar(
      'Project Details',
      'Details for ${project.name}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _showAddProjectDialog() {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final technologiesController = TextEditingController();
    final repositoryController = TextEditingController();
    String selectedStatus = 'Planning';

    Get.dialog(
      AlertDialog(
        title: const Text('Create New Project'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Project Name',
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
                controller: repositoryController,
                decoration: const InputDecoration(
                  labelText: 'Repository URL (optional)',
                  border: OutlineInputBorder(),
                ),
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

              controller.createProject(
                name: nameController.text,
                description: descriptionController.text,
                status: selectedStatus,
                progress: 0.0,
                technologies: technologies,
                repositoryUrl: repositoryController.text.isEmpty 
                    ? null 
                    : repositoryController.text,
              );
              Get.back();
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _showEditProjectDialog(project) {
    final nameController = TextEditingController(text: project.name);
    final descriptionController = TextEditingController(text: project.description);
    final technologiesController = TextEditingController(
      text: project.technologies.join(', ')
    );
    final repositoryController = TextEditingController(text: project.repositoryUrl ?? '');
    String selectedStatus = project.status;
    double progress = project.progress;

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Project'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Project Name',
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
                controller: repositoryController,
                decoration: const InputDecoration(
                  labelText: 'Repository URL (optional)',
                  border: OutlineInputBorder(),
                ),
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

              final updatedProject = project.copyWith(
                name: nameController.text,
                description: descriptionController.text,
                status: selectedStatus,
                progress: progress,
                technologies: technologies,
                repositoryUrl: repositoryController.text.isEmpty 
                    ? null 
                    : repositoryController.text,
              );

              controller.updateProject(updatedProject);
              Get.back();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(project) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Project'),
        content: Text('Are you sure you want to delete "${project.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteProject(project.id);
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