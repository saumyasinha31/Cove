import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/interview_question_controller.dart';
import '../../domain/entities/interview_question_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_button.dart';
import '../../../../core/widgets/ocean_card.dart';

class InterviewQuestionsScreen extends GetView<InterviewQuestionController> {
  const InterviewQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: AppBar(
        title: const Text('Interview Questions'),
        backgroundColor: OceanColors.navy,
        foregroundColor: OceanColors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearchDialog,
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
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
        onPressed: _showAddQuestionDialog,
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
          // Statistics Overview
          AnimatedListItem(
            index: 0,
            child: _buildStatisticsSection(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Search Bar
          AnimatedListItem(
            index: 1,
            child: _buildSearchBar(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Filter Chips
          AnimatedListItem(
            index: 2,
            child: _buildFilterChips(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Questions List
          AnimatedListItem(
            index: 3,
            child: _buildQuestionsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsSection() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Progress Overview',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Review Progress
          Obx(() => Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Review Progress',
                    style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
                  ),
                  Text(
                    '${controller.reviewProgress.toStringAsFixed(0)}%',
                    style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
                      color: OceanColors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: AppSpacing.sm),
              
              LinearProgressIndicator(
                value: controller.reviewProgress / 100,
                backgroundColor: OceanColors.seafoam.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(OceanColors.teal),
              ),
            ],
          )),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Category Statistics
          Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard('Technical', controller.technicalQuestions.length),
              _buildStatCard('Behavioral', controller.behavioralQuestions.length),
              _buildStatCard('System Design', controller.systemDesignQuestions.length),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, int count) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: Theme.of(Get.context!).textTheme.headlineMedium?.copyWith(
            color: OceanColors.teal,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
            color: OceanColors.oceanBlue,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return OceanCard(
      child: TextField(
        onChanged: controller.setSearchQuery,
        decoration: InputDecoration(
          hintText: 'Search questions...',
          prefixIcon: Icon(Icons.search, color: OceanColors.teal),
          border: InputBorder.none,
          hintStyle: TextStyle(color: OceanColors.oceanBlue.withOpacity(0.7)),
        ),
        style: TextStyle(color: OceanColors.navy),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category Filter
        Text(
          'Category',
          style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
            color: OceanColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Obx(() => Wrap(
          spacing: AppSpacing.sm,
          children: controller.categories.map((category) {
            final isSelected = controller.selectedCategory == category;
            return FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (_) => controller.setSelectedCategory(category),
              backgroundColor: OceanColors.seafoam.withOpacity(0.3),
              selectedColor: OceanColors.teal,
              labelStyle: TextStyle(
                color: isSelected ? OceanColors.white : OceanColors.navy,
              ),
            );
          }).toList(),
        )),
        
        const SizedBox(height: AppSpacing.md),
        
        // Difficulty Filter
        Text(
          'Difficulty',
          style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
            color: OceanColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Obx(() => Wrap(
          spacing: AppSpacing.sm,
          children: controller.difficulties.map((difficulty) {
            final isSelected = controller.selectedDifficulty == difficulty;
            return FilterChip(
              label: Text(difficulty),
              selected: isSelected,
              onSelected: (_) => controller.setSelectedDifficulty(difficulty),
              backgroundColor: OceanColors.seafoam.withOpacity(0.3),
              selectedColor: OceanColors.teal,
              labelStyle: TextStyle(
                color: isSelected ? OceanColors.white : OceanColors.navy,
              ),
            );
          }).toList(),
        )),
        
        const SizedBox(height: AppSpacing.md),
        
        // Show Only Unreviewed Toggle
        Obx(() => CheckboxListTile(
          title: Text(
            'Show only unreviewed',
            style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
              color: OceanColors.navy,
            ),
          ),
          value: controller.showOnlyUnreviewed,
          onChanged: (_) => controller.toggleShowOnlyUnreviewed(),
          activeColor: OceanColors.teal,
          contentPadding: EdgeInsets.zero,
        )),
      ],
    );
  }

  Widget _buildQuestionsList() {
    return Obx(() {
      if (controller.filteredQuestions.isEmpty) {
        return _buildEmptyState();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Questions (${controller.filteredQuestions.length})',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredQuestions.length,
            separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) {
              final question = controller.filteredQuestions[index];
              return AnimatedListItem(
                index: index,
                child: _buildQuestionCard(question),
              );
            },
          ),
        ],
      );
    });
  }

  Widget _buildQuestionCard(InterviewQuestionEntity question) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with category and difficulty
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: _getCategoryColor(question.category).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  question.category,
                  style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                    color: _getCategoryColor(question.category),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(question.difficulty).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  question.difficulty,
                  style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                    color: _getDifficultyColor(question.difficulty),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Question text
          Text(
            question.question,
            style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w500,
            ),
          ),
          
          if (question.answer != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Answer: ${question.answer}',
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                color: OceanColors.oceanBlue,
              ),
            ),
          ],
          
          if (question.notes != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Notes: ${question.notes}',
              style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                color: OceanColors.oceanBlue.withOpacity(0.8),
              ),
            ),
          ],
          
          const SizedBox(height: AppSpacing.md),
          
          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    question.reviewed ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: question.reviewed ? OceanColors.success : OceanColors.oceanBlue,
                    size: 20,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    question.reviewed ? 'Reviewed' : 'Not reviewed',
                    style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                      color: question.reviewed ? OceanColors.success : OceanColors.oceanBlue,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      question.reviewed ? Icons.undo : Icons.check,
                      color: OceanColors.teal,
                    ),
                    onPressed: () => controller.toggleQuestionReviewed(question.id),
                  ),
                  IconButton(
                    icon: Icon(Icons.edit, color: OceanColors.oceanBlue),
                    onPressed: () => _showEditQuestionDialog(question),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: OceanColors.coral),
                    onPressed: () => _showDeleteConfirmation(question.id),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Icon(
              Icons.quiz_outlined,
              size: 64,
              color: OceanColors.oceanBlue.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No questions found',
              style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Add your first interview question to get started',
              style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                color: OceanColors.oceanBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OceanButton(
              text: 'Add Question',
              onPressed: _showAddQuestionDialog,
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Technical':
        return OceanColors.teal;
      case 'Behavioral':
        return OceanColors.aqua;
      case 'System Design':
        return OceanColors.oceanBlue;
      default:
        return OceanColors.navy;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return OceanColors.success;
      case 'Medium':
        return OceanColors.warning;
      case 'Hard':
        return OceanColors.coral;
      default:
        return OceanColors.navy;
    }
  }

  void _showSearchDialog() {
    // Implementation for search dialog
    Get.dialog(
      AlertDialog(
        title: const Text('Search Questions'),
        content: TextField(
          onChanged: controller.setSearchQuery,
          decoration: const InputDecoration(
            hintText: 'Enter search terms...',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    // Implementation for filter dialog
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: const BoxDecoration(
          color: OceanColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter Questions',
              style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _buildFilterChips(),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OceanButton(
                    text: 'Clear Filters',
                    onPressed: () {
                      controller.clearFilters();
                      Get.back();
                    },
                    variant: OceanButtonVariant.secondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: OceanButton(
                    text: 'Apply',
                    onPressed: () => Get.back(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddQuestionDialog() {
    final questionController = TextEditingController();
    final answerController = TextEditingController();
    final notesController = TextEditingController();
    String selectedCategory = 'Technical';
    String selectedDifficulty = 'Easy';

    Get.dialog(
      AlertDialog(
        title: const Text('Add Question'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(
                  labelText: 'Question',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: ['Technical', 'Behavioral', 'System Design']
                    .map((category) => DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        ))
                    .toList(),
                onChanged: (value) => selectedCategory = value!,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: selectedDifficulty,
                decoration: const InputDecoration(
                  labelText: 'Difficulty',
                  border: OutlineInputBorder(),
                ),
                items: ['Easy', 'Medium', 'Hard']
                    .map((difficulty) => DropdownMenuItem(
                          value: difficulty,
                          child: Text(difficulty),
                        ))
                    .toList(),
                onChanged: (value) => selectedDifficulty = value!,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: answerController,
                decoration: const InputDecoration(
                  labelText: 'Answer (Optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (Optional)',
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
              if (questionController.text.isNotEmpty) {
                controller.addQuestion(
                  question: questionController.text,
                  category: selectedCategory,
                  difficulty: selectedDifficulty,
                  answer: answerController.text.isEmpty ? null : answerController.text,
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

  void _showEditQuestionDialog(InterviewQuestionEntity question) {
    final questionController = TextEditingController(text: question.question);
    final answerController = TextEditingController(text: question.answer ?? '');
    final notesController = TextEditingController(text: question.notes ?? '');
    String selectedCategory = question.category;
    String selectedDifficulty = question.difficulty;

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Question'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(
                  labelText: 'Question',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: ['Technical', 'Behavioral', 'System Design']
                    .map((category) => DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        ))
                    .toList(),
                onChanged: (value) => selectedCategory = value!,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                value: selectedDifficulty,
                decoration: const InputDecoration(
                  labelText: 'Difficulty',
                  border: OutlineInputBorder(),
                ),
                items: ['Easy', 'Medium', 'Hard']
                    .map((difficulty) => DropdownMenuItem(
                          value: difficulty,
                          child: Text(difficulty),
                        ))
                    .toList(),
                onChanged: (value) => selectedDifficulty = value!,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: answerController,
                decoration: const InputDecoration(
                  labelText: 'Answer (Optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (Optional)',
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
              if (questionController.text.isNotEmpty) {
                final updatedQuestion = question.copyWith(
                  question: questionController.text,
                  category: selectedCategory,
                  difficulty: selectedDifficulty,
                  answer: answerController.text.isEmpty ? null : answerController.text,
                  notes: notesController.text.isEmpty ? null : notesController.text,
                );
                controller.updateQuestion(updatedQuestion);
                Get.back();
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(String questionId) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Question'),
        content: const Text('Are you sure you want to delete this question? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteQuestion(questionId);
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