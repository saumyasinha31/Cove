import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/calendar_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/animation_constants.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class AnimatedDateSelector extends GetView<CalendarController> {
  const AnimatedDateSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Obx(() => _buildDateList()),
    );
  }

  Widget _buildDateList() {
    final selectedDate = controller.selectedDate;
    
    // Generate a list of dates around the selected date
    final dates = _generateDateRange(selectedDate);
    
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: dates.length,
      itemBuilder: (context, index) {
        final date = dates[index];
        final isSelected = app_date_utils.DateUtils.isSameDay(date, selectedDate);
        final isToday = app_date_utils.DateUtils.isToday(date);
        final hasActivities = controller.hasActivitiesForDate(date);
        
        return AnimatedContainer(
          duration: AnimationConstants.normal,
          curve: AnimationConstants.easeInOut,
          margin: const EdgeInsets.only(right: AppSpacing.sm),
          child: _buildDateItem(date, isSelected, isToday, hasActivities),
        );
      },
    );
  }

  Widget _buildDateItem(DateTime date, bool isSelected, bool isToday, bool hasActivities) {
    return GestureDetector(
      onTap: () => controller.selectDate(date),
      child: AnimatedContainer(
        duration: AnimationConstants.normal,
        curve: AnimationConstants.easeInOut,
        width: 60,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: _getDateItemColor(isSelected, isToday, hasActivities),
          borderRadius: BorderRadius.circular(12),
          border: isToday && !isSelected
              ? Border.all(color: OceanColors.teal, width: 2)
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: OceanColors.teal.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _getWeekdayAbbreviation(date.weekday),
              style: AppTextStyles.bodyMedium.copyWith(
                color: _getDateTextColor(isSelected, isToday),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  date.day.toString(),
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: _getDateTextColor(isSelected, isToday),
                    fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
                if (hasActivities && !isSelected)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isToday ? OceanColors.teal : OceanColors.coral,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<DateTime> _generateDateRange(DateTime centerDate) {
    final dates = <DateTime>[];
    
    // Generate 7 days before and 7 days after the center date
    for (int i = -7; i <= 7; i++) {
      dates.add(centerDate.add(Duration(days: i)));
    }
    
    return dates;
  }

  Color _getDateItemColor(bool isSelected, bool isToday, bool hasActivities) {
    if (isSelected) {
      return OceanColors.teal;
    }
    
    if (isToday) {
      return OceanColors.mint.withOpacity(0.3);
    }
    
    if (hasActivities) {
      return OceanColors.aqua.withOpacity(0.2);
    }
    
    return OceanColors.white;
  }

  Color _getDateTextColor(bool isSelected, bool isToday) {
    if (isSelected) {
      return OceanColors.white;
    }
    
    if (isToday) {
      return OceanColors.teal;
    }
    
    return OceanColors.navy;
  }

  String _getWeekdayAbbreviation(int weekday) {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return weekdays[weekday - 1];
  }
}