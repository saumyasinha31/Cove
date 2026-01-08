import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_application_controller.dart';
import '../widgets/job_application_card.dart';
import '../widgets/job_application_stats_widget.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_button.dart';
import '../../../../core/widgets/ocean_card.dart';

class JobApplicationsScreen extends GetView<JobApplicationController> {
  const JobApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: AppBar(
        title: const Text('Job Applications'),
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
        onPressed: _showAddApplicationDialog,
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
          // Application Statistics
          AnimatedListItem(
            index: 0,
            child: JobApplicationStatsWidget(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Status Filter Tabs
          AnimatedListItem(
            index: 1,
            child: _buildStatusTabs(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Applications List
          AnimatedListItem(
            index: 2,
            child: _buildApplicationsList(),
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

  Widget _buildApplicationsList() {
    return Obx(() {
      final filteredApplications = controller.selectedStatus == 'All'
          ? controller.jobApplications
          : controller.getJobApplicationsByStatus(controller.selectedStatus);

      if (filteredApplications.isEmpty) {
        return _buildEmptyState();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.selectedStatus == 'All' 
                ? 'All Applications (${filteredApplications.length})'
                : '${controller.selectedStatus} Applications (${filteredApplications.length})',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...filteredApplications.asMap().entries.map((entry) {
            final index = entry.key;
            final application = entry.value;
            return AnimatedListItem(
              index: index,
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: JobApplicationCard(
                  application: application,
                  onTap: () => _showApplicationDetails(application),
                  onEdit: () => _showEditApplicationDialog(application),
                  onDelete: () => _showDeleteConfirmation(application),
                  onStatusChange: (newStatus) => controller.updateApplicationStatus(application.id, newStatus),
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
              Icons.work_outline,
              size: 64,
              color: OceanColors.teal.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No job applications yet',
              style: Theme.of(Get.context!).textTheme.headlineMedium?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Start tracking your job applications to manage your career journey!',
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                color: OceanColors.oceanBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OceanButton(
              text: 'Add First Application',
              onPressed: _showAddApplicationDialog,
            ),
          ],
        ),
      ),
    );
  }

  void _showApplicationDetails(application) {
    Get.dialog(
      AlertDialog(
        title: Text('${application.position} at ${application.company}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('Status', application.status),
              _buildDetailRow('Applied Date', application.applicationDate),
              if (application.interviewDate != null)
                _buildDetailRow('Interview Date', application.interviewDate!),
              if (application.notes != null && application.notes!.isNotEmpty)
                _buildDetailRow('Notes', application.notes!),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              _showEditApplicationDialog(application);
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: OceanColors.navy,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                color: OceanColors.oceanBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddApplicationDialog() {
    final companyController = TextEditingController();
    final positionController = TextEditingController();
    final notesController = TextEditingController();
    String selectedStatus = 'Applied';

    Get.dialog(
      AlertDialog(
        title: const Text('Add Job Application'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: companyController,
                decoration: const InputDecoration(
                  labelText: 'Company Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: positionController,
                decoration: const InputDecoration(
                  labelText: 'Position',
                  border: OutlineInputBorder(),
                ),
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
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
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
              if (companyController.text.isNotEmpty && positionController.text.isNotEmpty) {
                controller.createJobApplication(
                  company: companyController.text,
                  position: positionController.text,
                  status: selectedStatus,
                  notes: notesController.text.isEmpty ? null : notesController.text,
                );
                Get.back();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditApplicationDialog(application) {
    final companyController = TextEditingController(text: application.company);
    final positionController = TextEditingController(text: application.position);
    final notesController = TextEditingController(text: application.notes ?? '');
    String selectedStatus = application.status;

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Job Application'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: companyController,
                decoration: const InputDecoration(
                  labelText: 'Company Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: positionController,
                decoration: const InputDecoration(
                  labelText: 'Position',
                  border: OutlineInputBorder(),
                ),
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
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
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
              final updatedApplication = application.copyWith(
                company: companyController.text,
                position: positionController.text,
                status: selectedStatus,
                notes: notesController.text.isEmpty ? null : notesController.text,
              );

              controller.updateJobApplication(updatedApplication);
              Get.back();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(application) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Application'),
        content: Text('Are you sure you want to delete the application for "${application.position}" at "${application.company}"?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteJobApplication(application.id);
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