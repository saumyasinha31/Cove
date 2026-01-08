import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/calendar_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class CalendarGrid extends GetView<CalendarController> {
  const CalendarGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: OceanColors.white,
        borderRadius: BorderRadius.circular(16),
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
          _buildWeekdayHeaders(),
          const SizedBox(height: AppSpacing.sm),
          Obx(() => _buildCalendarDays()),
        ],
      ),
    );
  }

  Widget _buildWeekdayHeaders() {
    const weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    
    return Row(
      children: weekdays.map((weekday) {
        return Expanded(
          child: Center(
            child: Text(
              weekday,
              style: AppTextStyles.labelLarge.copyWith(
                color: OceanColors.oceanBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCalendarDays() {
    final calendarGrid = controller.getCalendarGrid();
    
    return Column(
      children: calendarGrid.map((week) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
          child: Row(
            children: week.map((date) {
              return Expanded(
                child: _buildDayCell(date),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDayCell(DateTime? date) {
    if (date == null) {
      return const SizedBox(height: 48);
    }

    final isSelected = app_date_utils.DateUtils.isSameDay(date, controller.selectedDate);
    final isToday = app_date_utils.DateUtils.isToday(date);
    final hasActivities = controller.hasActivitiesForDate(date);
    final activitiesCount = controller.getActivitiesCountForDate(date);
    
    return GestureDetector(
      onTap: () => controller.selectDate(date),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 48,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: _getDayCellColor(isSelected, isToday, hasActivities),
          borderRadius: BorderRadius.circular(8),
          border: isToday && !isSelected
              ? Border.all(color: OceanColors.teal, width: 2)
              : null,
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                date.day.toString(),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: _getDayTextColor(isSelected, isToday, hasActivities),
                  fontWeight: isSelected || isToday ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            if (hasActivities && !isSelected)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: isToday ? OceanColors.white : OceanColors.teal,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      activitiesCount > 9 ? '9+' : activitiesCount.toString(),
                      style: TextStyle(
                        color: isToday ? OceanColors.teal : OceanColors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getDayCellColor(bool isSelected, bool isToday, bool hasActivities) {
    if (isSelected) {
      return OceanColors.teal;
    }
    
    if (isToday) {
      return OceanColors.mint.withOpacity(0.3);
    }
    
    if (hasActivities) {
      return OceanColors.aqua.withOpacity(0.2);
    }
    
    return Colors.transparent;
  }

  Color _getDayTextColor(bool isSelected, bool isToday, bool hasActivities) {
    if (isSelected) {
      return OceanColors.white;
    }
    
    if (isToday) {
      return OceanColors.teal;
    }
    
    if (hasActivities) {
      return OceanColors.navy;
    }
    
    return OceanColors.oceanBlue;
  }
}