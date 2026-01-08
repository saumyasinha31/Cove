import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dsa_controller.dart';
import '../widgets/problem_stats_widget.dart';
import '../widgets/rating_graph_widget.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_button.dart';
import '../../../../core/widgets/ocean_card.dart';

class DSAScreen extends GetView<DSAController> {
  const DSAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: AppBar(
        title: const Text('DSA Tracker'),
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
          // Problem Statistics
          AnimatedListItem(
            index: 0,
            child: ProblemStatsWidget(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Rating Graph
          AnimatedListItem(
            index: 1,
            child: RatingGraphWidget(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Theory Topics Section
          AnimatedListItem(
            index: 2,
            child: _buildTheoryTopicsSection(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Recent Problems Section
          AnimatedListItem(
            index: 3,
            child: _buildRecentProblemsSection(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Recent Contests Section
          AnimatedListItem(
            index: 4,
            child: _buildRecentContestsSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildTheoryTopicsSection() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Theory Topics',
                style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
                  color: OceanColors.navy,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Obx(() => Text(
                '${controller.theoryProgress.toStringAsFixed(0)}%',
                style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
                  color: OceanColors.teal,
                  fontWeight: FontWeight.w600,
                ),
              )),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Progress bar
          Obx(() => LinearProgressIndicator(
            value: controller.theoryProgress / 100,
            backgroundColor: OceanColors.seafoam.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(OceanColors.teal),
          )),
          
          const SizedBox(height: AppSpacing.md),
          
          // Topics checklist
          Obx(() => Column(
            children: controller.theoryTopics.entries.map((entry) {
              return CheckboxListTile(
                title: Text(
                  entry.key,
                  style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                    color: OceanColors.navy,
                  ),
                ),
                value: entry.value,
                onChanged: (_) => controller.toggleTheoryTopic(entry.key),
                activeColor: OceanColors.teal,
                contentPadding: EdgeInsets.zero,
              );
            }).toList(),
          )),
        ],
      ),
    );
  }

  Widget _buildRecentProblemsSection() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Problems',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          Obx(() {
            final recentProblems = controller.recentProblems;
            
            if (recentProblems.isEmpty) {
              return _buildEmptyState(
                icon: Icons.code,
                title: 'No problems yet',
                subtitle: 'Start solving problems to track your progress!',
              );
            }
            
            return Column(
              children: recentProblems.map((problem) {
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: OceanColors.seafoam.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: OceanColors.seafoam.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              problem.title,
                              style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
                                color: OceanColors.navy,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Row(
                              children: [
                                _buildPlatformChip(problem.platform),
                                const SizedBox(width: AppSpacing.sm),
                                _buildDifficultyChip(problem.difficulty),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Text(
                        problem.date.split('T')[0],
                        style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                          color: OceanColors.oceanBlue,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRecentContestsSection() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Contests',
            style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          Obx(() {
            final recentContests = controller.recentContests;
            
            if (recentContests.isEmpty) {
              return _buildEmptyState(
                icon: Icons.emoji_events,
                title: 'No contests yet',
                subtitle: 'Participate in contests to track your rating!',
              );
            }
            
            return Column(
              children: recentContests.map((contest) {
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: OceanColors.mint.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: OceanColors.mint.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              contest.name,
                              style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
                                color: OceanColors.navy,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Row(
                              children: [
                                _buildPlatformChip(contest.platform),
                                const SizedBox(width: AppSpacing.sm),
                                Text(
                                  'Rank: ${contest.rank}',
                                  style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                                    color: OceanColors.oceanBlue,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            contest.ratingChange >= 0 
                                ? '+${contest.ratingChange}'
                                : '${contest.ratingChange}',
                            style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                              color: contest.ratingChange >= 0 
                                  ? OceanColors.success
                                  : OceanColors.coral,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${contest.newRating}',
                            style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                              color: OceanColors.oceanBlue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          Icon(
            icon,
            size: 48,
            color: OceanColors.teal.withOpacity(0.5),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            subtitle,
            style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
              color: OceanColors.oceanBlue,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPlatformChip(String platform) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: OceanColors.teal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        platform,
        style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
          color: OceanColors.teal,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildDifficultyChip(String difficulty) {
    Color color;
    switch (difficulty.toLowerCase()) {
      case 'easy':
        color = OceanColors.success;
        break;
      case 'medium':
        color = OceanColors.warning;
        break;
      case 'hard':
        color = OceanColors.coral;
        break;
      default:
        color = OceanColors.oceanBlue;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        difficulty,
        style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: _showAddBottomSheet,
      backgroundColor: OceanColors.teal,
      child: const Icon(Icons.add, color: OceanColors.white),
    );
  }

  void _showAddBottomSheet() {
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
            Text(
              'Add New Entry',
              style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OceanButton(
                    text: 'Add Problem',
                    onPressed: () {
                      Get.back();
                      _showAddProblemDialog();
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: OceanButton(
                    text: 'Add Contest',
                    onPressed: () {
                      Get.back();
                      _showAddContestDialog();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddProblemDialog() {
    final titleController = TextEditingController();
    final tagsController = TextEditingController();
    final notesController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: const Text('Add Problem'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Problem Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedPlatform,
                decoration: const InputDecoration(
                  labelText: 'Platform',
                  border: OutlineInputBorder(),
                ),
                items: controller.platforms.map((platform) {
                  return DropdownMenuItem(
                    value: platform,
                    child: Text(platform),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) controller.setSelectedPlatform(value);
                },
              )),
              const SizedBox(height: AppSpacing.md),
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedDifficulty,
                decoration: const InputDecoration(
                  labelText: 'Difficulty',
                  border: OutlineInputBorder(),
                ),
                items: controller.difficulties.map((difficulty) {
                  return DropdownMenuItem(
                    value: difficulty,
                    child: Text(difficulty),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) controller.setSelectedDifficulty(value);
                },
              )),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: tagsController,
                decoration: const InputDecoration(
                  labelText: 'Tags (comma separated)',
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
              final tags = tagsController.text
                  .split(',')
                  .map((tag) => tag.trim())
                  .where((tag) => tag.isNotEmpty)
                  .toList();

              controller.addProblem(
                title: titleController.text,
                platform: controller.selectedPlatform,
                difficulty: controller.selectedDifficulty,
                tags: tags,
                notes: notesController.text.isEmpty ? null : notesController.text,
              );
              Get.back();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showAddContestDialog() {
    final nameController = TextEditingController();
    final rankController = TextEditingController();
    final ratingChangeController = TextEditingController();
    final newRatingController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: const Text('Add Contest'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Contest Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Obx(() => DropdownButtonFormField<String>(
                value: controller.selectedPlatform,
                decoration: const InputDecoration(
                  labelText: 'Platform',
                  border: OutlineInputBorder(),
                ),
                items: controller.platforms.map((platform) {
                  return DropdownMenuItem(
                    value: platform,
                    child: Text(platform),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) controller.setSelectedPlatform(value);
                },
              )),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: rankController,
                decoration: const InputDecoration(
                  labelText: 'Rank',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: ratingChangeController,
                decoration: const InputDecoration(
                  labelText: 'Rating Change',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: newRatingController,
                decoration: const InputDecoration(
                  labelText: 'New Rating',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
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
              controller.addContest(
                name: nameController.text,
                platform: controller.selectedPlatform,
                rank: int.tryParse(rankController.text) ?? 0,
                ratingChange: int.tryParse(ratingChangeController.text) ?? 0,
                newRating: int.tryParse(newRatingController.text) ?? 0,
              );
              Get.back();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}