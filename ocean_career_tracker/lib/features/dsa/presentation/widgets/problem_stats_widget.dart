import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dsa_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';

class ProblemStatsWidget extends GetView<DSAController> {
  const ProblemStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Problem Statistics',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Total problems count
          Obx(() => _buildStatRow(
            'Total Problems Solved',
            controller.totalProblemsCount.toString(),
            OceanColors.teal,
          )),
          
          const SizedBox(height: AppSpacing.md),
          
          // Platform-wise breakdown
          Obx(() {
            final stats = controller.problemStats;
            
            if (stats.isEmpty) {
              return _buildEmptyState();
            }
            
            return Column(
              children: stats.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _buildStatRow(
                    entry.key,
                    entry.value.toString(),
                    _getPlatformColor(entry.key),
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
              color: OceanColors.navy,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            value,
            style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          Icon(
            Icons.code_off,
            size: 48,
            color: OceanColors.teal.withOpacity(0.5),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No problems solved yet',
            style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Start solving problems to see your statistics!',
            style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
              color: OceanColors.oceanBlue,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getPlatformColor(String platform) {
    switch (platform.toLowerCase()) {
      case 'leetcode':
        return OceanColors.teal;
      case 'codeforces':
        return OceanColors.oceanBlue;
      case 'codechef':
        return OceanColors.mint;
      case 'hackerrank':
        return OceanColors.aqua;
      case 'atcoder':
        return OceanColors.deepBlue;
      default:
        return OceanColors.navy;
    }
  }
}