import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/ocean_gradients.dart';
import '../../../../core/theme/app_spacing.dart';

class OceanHeader extends GetView<DashboardController> {
  const OceanHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: OceanGradients.headerGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App title and date navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ocean Career',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: OceanColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Tracker',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: OceanColors.mint,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
                
                // Date navigation
                _buildDateNavigation(),
              ],
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Current date display
            Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.formattedSelectedDate,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: OceanColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  controller.isToday 
                      ? 'Today' 
                      : _getRelativeDateText(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: OceanColors.seafoam,
                  ),
                ),
              ],
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildDateNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: OceanColors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildNavButton(
            icon: Icons.chevron_left,
            onTap: controller.goToPreviousDay,
          ),
          
          // Today button
          GestureDetector(
            onTap: controller.goToToday,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: Obx(() => Text(
                controller.isToday ? 'Today' : 'Go to Today',
                style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                  color: OceanColors.white,
                  fontWeight: FontWeight.w500,
                ),
              )),
            ),
          ),
          
          _buildNavButton(
            icon: Icons.chevron_right,
            onTap: controller.goToNextDay,
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: Icon(
          icon,
          color: OceanColors.white,
          size: 20,
        ),
      ),
    );
  }

  String _getRelativeDateText() {
    final now = DateTime.now();
    final selectedDate = controller.selectedDate;
    final difference = selectedDate.difference(now).inDays;
    
    if (difference == -1) return 'Yesterday';
    if (difference == 1) return 'Tomorrow';
    if (difference < -1) return '${-difference} days ago';
    if (difference > 1) return 'In $difference days';
    
    return '';
  }
}