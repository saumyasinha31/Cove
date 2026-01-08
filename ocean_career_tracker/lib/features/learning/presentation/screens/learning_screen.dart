import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/learning_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/animated_progress_bar.dart';
import '../../../../core/widgets/ocean_button.dart';
import '../../../../core/widgets/ocean_card.dart';

class LearningScreen extends GetView<LearningController> {
  const LearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: AppBar(
        title: const Text('Learning Tracker'),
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
      floatingActionButton: _buildFloatingActionButton(),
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
          // Overall Progress Section
          AnimatedListItem(
            index: 0,
            child: _buildOverallProgressSection(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Subject Selection
          AnimatedListItem(
            index: 1,
            child: _buildSubjectSelector(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Subject Progress
          AnimatedListItem(
            index: 2,
            child: _buildSubjectProgressSection(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Topics List
          AnimatedListItem(
            index: 3,
            child: _buildTopicsSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallProgressSection() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Learning Progress',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => Text(
                      '${controller.overallProgress.toStringAsFixed(1)}%',
                      style: Theme.of(Get.context!).textTheme.displayMedium?.copyWith(
                        color: OceanColors.teal,
                        fontWeight: FontWeight.bold,
                      ),
                    )),
                    const SizedBox(height: AppSpacing.sm),
                    Obx(() => AnimatedProgressBar(
                      progress: controller.overallProgress / 100,
                      height: 8,
                      backgroundColor: OceanColors.seafoam.withOpacity(0.3),
                      progressColor: OceanColors.teal,
                    )),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Obx(() => Text(
                    '${controller.completedTopicsCount}',
                    style: Theme.of(Get.context!).textTheme.displaySmall?.copyWith(
                      color: OceanColors.navy,
                      fontWeight: FontWeight.bold,
                    ),
                  )),
                  Text(
                    'Completed',
                    style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Obx(() => Text(
                    '${controller.totalTopicsCount}',
                    style: Theme.of(Get.context!).textTheme.displaySmall?.copyWith(
                      color: OceanColors.navy,
                      fontWeight: FontWeight.bold,
                    ),
                  )),
                  Text(
                    'Total',
                    style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectSelector() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Subject',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          Obx(() => Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: controller.subjects.map((subject) {
              final isSelected = controller.selectedSubject == subject;
              return GestureDetector(
                onTap: () => controller.setSelectedSubject(subject),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? OceanColors.teal 
                        : OceanColors.seafoam.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected 
                          ? OceanColors.teal 
                          : OceanColors.seafoam.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    subject,
                    style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                      color: isSelected 
                          ? OceanColors.white 
                          : OceanColors.navy,
                      fontWeight: isSelected 
                          ? FontWeight.w600 
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            }).toList(),
          )),
        ],
      ),
    );
  }

  Widget _buildSubjectProgressSection() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Text(
            '${controller.selectedSubject} Progress',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          )),
          
          const SizedBox(height: AppSpacing.md),
          
          Obx(() {
            final progress = controller.getSubjectProgressValue(controller.selectedSubject);
            final topicsInSubject = controller.getTopicsBySubject(controller.selectedSubject);
            final completedInSubject = topicsInSubject.where((t) => t.completed).length;
            
            return Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${progress.toStringAsFixed(1)}%',
                        style: Theme.of(Get.context!).textTheme.displayMedium?.copyWith(
                          color: OceanColors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AnimatedProgressBar(
                        progress: progress / 100,
                        height: 8,
                        backgroundColor: OceanColors.seafoam.withOpacity(0.3),
                        progressColor: OceanColors.teal,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Text(
                  '$completedInSubject / ${topicsInSubject.length}',
                  style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
                    color: OceanColors.navy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTopicsSection() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Text(
            '${controller.selectedSubject} Topics',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          )),
          
          const SizedBox(height: AppSpacing.md),
          
          Obx(() {
            final topicsForSubject = controller.topicsForSelectedSubject;
            
            if (topicsForSubject.isEmpty) {
              return _buildEmptyState();
            }
            
            return Column(
              children: topicsForSubject.map((topic) {
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _buildTopicItem(topic),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTopicItem(dynamic topic) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: topic.completed 
            ? OceanColors.mint.withOpacity(0.1)
            : OceanColors.seafoam.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: topic.completed 
              ? OceanColors.mint.withOpacity(0.3)
              : OceanColors.seafoam.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => controller.toggleTopicCompletion(topic),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: topic.completed ? OceanColors.teal : Colors.transparent,
                border: Border.all(
                  color: topic.completed ? OceanColors.teal : OceanColors.oceanBlue,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: topic.completed
                  ? const Icon(
                      Icons.check,
                      color: OceanColors.white,
                      size: 16,
                    )
                  : null,
            ),
          ),
          
          const SizedBox(width: AppSpacing.md),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  topic.topicName,
                  style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
                    color: OceanColors.navy,
                    fontWeight: FontWeight.w500,
                    decoration: topic.completed 
                        ? TextDecoration.lineThrough 
                        : TextDecoration.none,
                  ),
                ),
                if (topic.notes != null && topic.notes!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    topic.notes!,
                    style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
                  ),
                ],
                if (topic.completedDate != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Completed: ${topic.completedDate!.split('T')[0]}',
                    style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                      color: OceanColors.teal,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'edit_notes':
                  _showEditNotesDialog(topic);
                  break;
                case 'delete':
                  _showDeleteConfirmation(topic);
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit_notes',
                child: Row(
                  children: [
                    Icon(Icons.edit_note, size: 20),
                    SizedBox(width: 8),
                    Text('Edit Notes'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 20, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            child: Icon(
              Icons.more_vert,
              color: OceanColors.oceanBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          Icon(
            Icons.school,
            size: 48,
            color: OceanColors.teal.withOpacity(0.5),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(() => Text(
            'No topics in ${controller.selectedSubject}',
            style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          )),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Add your first topic to start tracking your learning progress!',
            style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
              color: OceanColors.oceanBlue,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: _showAddTopicDialog,
      backgroundColor: OceanColors.teal,
      child: const Icon(Icons.add, color: OceanColors.white),
    );
  }

  void _showAddTopicDialog() {
    final topicNameController = TextEditingController();
    final notesController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: const Text('Add Learning Topic'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedSubject,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  border: OutlineInputBorder(),
                ),
                items: controller.subjects.map((subject) {
                  return DropdownMenuItem(
                    value: subject,
                    child: Text(subject),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) controller.setSelectedSubject(value);
                },
              )),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: topicNameController,
                decoration: const InputDecoration(
                  labelText: 'Topic Name',
                  border: OutlineInputBorder(),
                ),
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
              if (topicNameController.text.isNotEmpty) {
                controller.addTopic(
                  subject: controller.selectedSubject,
                  topicName: topicNameController.text,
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

  void _showEditNotesDialog(dynamic topic) {
    final notesController = TextEditingController(text: topic.notes ?? '');

    Get.dialog(
      AlertDialog(
        title: Text('Edit Notes - ${topic.topicName}'),
        content: TextField(
          controller: notesController,
          decoration: const InputDecoration(
            labelText: 'Notes',
            border: OutlineInputBorder(),
          ),
          maxLines: 5,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.updateTopicNotes(topic, notesController.text);
              Get.back();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(dynamic topic) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Topic'),
        content: Text('Are you sure you want to delete "${topic.topicName}"?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteTopic(topic.id);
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