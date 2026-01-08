import 'package:flutter/material.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class WeeklyProgressSummary extends StatefulWidget {
  final WeeklyProgressEntity weeklyProgress;

  const WeeklyProgressSummary({
    super.key,
    required this.weeklyProgress,
  });

  @override
  State<WeeklyProgressSummary> createState() => _WeeklyProgressSummaryState();
}

class _WeeklyProgressSummaryState extends State<WeeklyProgressSummary>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late List<Animation<double>> _barAnimations;

  final List<String> _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    // Create staggered animations for each day
    _barAnimations = _dayNames.map((day) {
      final index = _dayNames.indexOf(day);
      final progress = widget.weeklyProgress.dailyProgress[day] ?? 0;
      final maxProgress = _getMaxProgress();
      final normalizedProgress = maxProgress > 0 ? progress / maxProgress : 0.0;
      
      return Tween<double>(
        begin: 0.0,
        end: normalizedProgress,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          index * 0.1,
          0.7 + (index * 0.1),
          curve: Curves.easeOut,
        ),
      ));
    }).toList();

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  double _getMaxProgress() {
    final values = widget.weeklyProgress.dailyProgress.values;
    return values.isEmpty ? 1.0 : values.reduce((a, b) => a > b ? a : b).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'This Week\'s Progress',
            style: AppTextStyles.headlineLarge.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          
          // Progress bars
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: _dayNames.map((day) {
              final index = _dayNames.indexOf(day);
              final progress = widget.weeklyProgress.dailyProgress[day] ?? 0;
              final isToday = _isToday(day);
              
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Column(
                    children: [
                      // Progress value
                      AnimatedBuilder(
                        animation: _barAnimations[index],
                        builder: (context, child) {
                          final animatedProgress = (_barAnimations[index].value * progress).round();
                          return Text(
                            '$animatedProgress',
                            style: AppTextStyles.labelLarge.copyWith(
                              color: isToday ? OceanColors.teal : OceanColors.oceanBlue,
                              fontWeight: isToday ? FontWeight.bold : FontWeight.w500,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      
                      // Progress bar
                      Container(
                        height: 80,
                        width: 24,
                        decoration: BoxDecoration(
                          color: OceanColors.mint.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: AnimatedBuilder(
                          animation: _barAnimations[index],
                          builder: (context, child) {
                            return Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                heightFactor: _barAnimations[index].value,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: isToday
                                          ? [OceanColors.teal, OceanColors.aqua]
                                          : [OceanColors.aqua, OceanColors.mint],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      
                      // Day label
                      Text(
                        day,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isToday ? OceanColors.teal : OceanColors.oceanBlue,
                          fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Week summary
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: OceanColors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Activities',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: OceanColors.oceanBlue,
                      ),
                    ),
                    Text(
                      '${_getTotalActivities()}',
                      style: AppTextStyles.headlineLarge.copyWith(
                        color: OceanColors.navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Daily Average',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: OceanColors.oceanBlue,
                      ),
                    ),
                    Text(
                      '${_getDailyAverage().toStringAsFixed(1)}',
                      style: AppTextStyles.headlineLarge.copyWith(
                        color: OceanColors.navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _isToday(String day) {
    final now = DateTime.now();
    final weekday = now.weekday; // 1 = Monday, 7 = Sunday
    final todayIndex = weekday - 1; // Convert to 0-based index
    final dayIndex = _dayNames.indexOf(day);
    return dayIndex == todayIndex;
  }

  int _getTotalActivities() {
    return widget.weeklyProgress.dailyProgress.values
        .fold(0, (sum, value) => sum + value);
  }

  double _getDailyAverage() {
    final total = _getTotalActivities();
    final daysWithData = widget.weeklyProgress.dailyProgress.values
        .where((value) => value > 0)
        .length;
    return daysWithData > 0 ? total / daysWithData : 0.0;
  }
}