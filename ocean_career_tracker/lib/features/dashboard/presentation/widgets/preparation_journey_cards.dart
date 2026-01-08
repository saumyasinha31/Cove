import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/routes/app_routes.dart';

class PreparationJourneyCards extends StatelessWidget {
  final List<CategoryProgress> categories;

  const PreparationJourneyCards({
    super.key,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Preparation Journey',
          style: AppTextStyles.headlineLarge.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (categories.isEmpty)
          _buildEmptyState()
        else
          Column(
            children: categories.map((category) {
              final index = categories.indexOf(category);
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _PreparationCard(
                  category: category,
                  index: index,
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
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
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: OceanColors.teal.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.waves,
              size: 48,
              color: OceanColors.teal,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Start Your Journey',
            style: AppTextStyles.headlineLarge.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Begin tracking your career development progress',
            style: AppTextStyles.bodyMedium.copyWith(
              color: OceanColors.oceanBlue,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _PreparationCard extends StatefulWidget {
  final CategoryProgress category;
  final int index;

  const _PreparationCard({
    required this.category,
    required this.index,
  });

  @override
  State<_PreparationCard> createState() => _PreparationCardState();
}

class _PreparationCardState extends State<_PreparationCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: widget.category.percentage / 100,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
    
    // Stagger animation based on index
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _navigateToCategory(widget.category.categoryName),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: OceanColors.navy.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Category icon and info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _getCategoryColor().withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _getCategoryIcon(),
                          color: _getCategoryColor(),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.category.categoryName,
                              style: AppTextStyles.headlineLarge.copyWith(
                                color: OceanColors.navy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${widget.category.completed}/${widget.category.total} completed',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: OceanColors.oceanBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // Progress bar
                  Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: _getCategoryColor().withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: AnimatedBuilder(
                      animation: _progressAnimation,
                      builder: (context, child) {
                        return FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: _progressAnimation.value,
                          child: Container(
                            decoration: BoxDecoration(
                              color: _getCategoryColor(),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            // Checkmark for completed categories
            if (widget.category.hasCheckmark) ...[
              const SizedBox(width: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: OceanColors.success.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: OceanColors.success,
                  size: 20,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor() {
    switch (widget.category.categoryName.toLowerCase()) {
      case 'development':
        return OceanColors.teal;
      case 'dsa':
        return OceanColors.aqua;
      case 'system design':
        return OceanColors.mint;
      case 'interview preparation':
        return OceanColors.oceanBlue;
      case 'projects':
        return OceanColors.deepBlue;
      case 'job applications':
        return OceanColors.navy;
      default:
        return OceanColors.teal;
    }
  }

  IconData _getCategoryIcon() {
    switch (widget.category.categoryName.toLowerCase()) {
      case 'development':
        return Icons.code_rounded;
      case 'dsa':
        return Icons.functions_rounded;
      case 'system design':
        return Icons.architecture_rounded;
      case 'interview preparation':
        return Icons.quiz_rounded;
      case 'projects':
        return Icons.folder_rounded;
      case 'job applications':
        return Icons.work_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  void _navigateToCategory(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'development':
        Get.toNamed(Routes.development);
        break;
      case 'dsa':
        Get.toNamed(Routes.dsa);
        break;
      case 'interview preparation':
        Get.toNamed(Routes.interviewQuestions);
        break;
      case 'projects':
        Get.toNamed(Routes.projects);
        break;
      case 'job applications':
        Get.toNamed(Routes.jobApplications);
        break;
      case 'learning':
        Get.toNamed(Routes.learning);
        break;
      default:
        Get.toNamed(Routes.calendar);
    }
  }
}