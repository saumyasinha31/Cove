import 'package:get/get.dart';
import '../../domain/entities/day_entry_entity.dart';
import '../../domain/usecases/get_day_entries_usecase.dart';
import '../../domain/usecases/get_day_entry_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class CalendarController extends GetxController {
  final GetDayEntriesUseCase getDayEntriesUseCase;
  final GetDayEntryUseCase getDayEntryUseCase;

  CalendarController({
    required this.getDayEntriesUseCase,
    required this.getDayEntryUseCase,
  });

  // Observable state
  final _selectedDate = DateTime.now().obs;
  final _currentMonth = DateTime.now().obs;
  final _dayEntries = <DayEntryEntity>[].obs;
  final _selectedDayEntry = Rxn<DayEntryEntity>();
  final _isLoading = false.obs;
  final _error = RxnString();

  // Getters
  DateTime get selectedDate => _selectedDate.value;
  DateTime get currentMonth => _currentMonth.value;
  List<DayEntryEntity> get dayEntries => _dayEntries;
  DayEntryEntity? get selectedDayEntry => _selectedDayEntry.value;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;

  // Computed properties
  String get formattedSelectedDate => app_date_utils.DateUtils.formatDate(selectedDate);
  String get selectedDateISO => app_date_utils.DateUtils.formatDateISO(selectedDate);
  String get formattedCurrentMonth => app_date_utils.DateUtils.formatMonth(currentMonth);
  bool get isSelectedDateToday => app_date_utils.DateUtils.isToday(selectedDate);

  // Get dates with entries for the current month
  List<String> get datesWithEntries {
    final monthStart = DateTime(currentMonth.year, currentMonth.month, 1);
    final monthEnd = DateTime(currentMonth.year, currentMonth.month + 1, 0);
    
    return dayEntries
        .where((entry) {
          final entryDate = DateTime.parse(entry.date);
          return entryDate.isAfter(monthStart.subtract(const Duration(days: 1))) &&
                 entryDate.isBefore(monthEnd.add(const Duration(days: 1)));
        })
        .map((entry) => entry.date)
        .toList();
  }

  // Get total activities for a specific date
  int getActivitiesCountForDate(DateTime date) {
    final dateISO = app_date_utils.DateUtils.formatDateISO(date);
    final entry = dayEntries.firstWhereOrNull((entry) => entry.date == dateISO);
    return entry?.totalActivities ?? 0;
  }

  // Check if a date has any activities
  bool hasActivitiesForDate(DateTime date) {
    return getActivitiesCountForDate(date) > 0;
  }

  @override
  void onInit() {
    super.onInit();
    loadMonthData();
    loadSelectedDayData();
  }

  /// Load day entries for the current month
  Future<void> loadMonthData() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final monthStart = DateTime(currentMonth.year, currentMonth.month, 1);
      final monthEnd = DateTime(currentMonth.year, currentMonth.month + 1, 0);
      
      final startDateISO = app_date_utils.DateUtils.formatDateISO(monthStart);
      final endDateISO = app_date_utils.DateUtils.formatDateISO(monthEnd);

      final entries = await getDayEntriesUseCase(startDateISO, endDateISO);
      _dayEntries.value = entries;
    } catch (e) {
      _error.value = 'Failed to load calendar data: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Load data for the selected day
  Future<void> loadSelectedDayData() async {
    try {
      final dayEntry = await getDayEntryUseCase(selectedDateISO);
      _selectedDayEntry.value = dayEntry;
    } catch (e) {
      _error.value = 'Failed to load day data: ${e.toString()}';
    }
  }

  /// Change the selected date
  Future<void> selectDate(DateTime date) async {
    if (app_date_utils.DateUtils.isSameDay(date, selectedDate)) return;
    
    _selectedDate.value = date;
    
    // If the selected date is in a different month, change the current month
    if (date.month != currentMonth.month || date.year != currentMonth.year) {
      await changeMonth(DateTime(date.year, date.month, 1));
    }
    
    await loadSelectedDayData();
  }

  /// Change the current month being viewed
  Future<void> changeMonth(DateTime month) async {
    final newMonth = DateTime(month.year, month.month, 1);
    if (app_date_utils.DateUtils.isSameMonth(newMonth, currentMonth)) return;
    
    _currentMonth.value = newMonth;
    await loadMonthData();
  }

  /// Go to previous month
  Future<void> goToPreviousMonth() async {
    final previousMonth = DateTime(currentMonth.year, currentMonth.month - 1, 1);
    await changeMonth(previousMonth);
  }

  /// Go to next month
  Future<void> goToNextMonth() async {
    final nextMonth = DateTime(currentMonth.year, currentMonth.month + 1, 1);
    await changeMonth(nextMonth);
  }

  /// Go to today's date
  Future<void> goToToday() async {
    final today = DateTime.now();
    await selectDate(today);
  }

  /// Navigate to a specific date (used for deep linking or external navigation)
  Future<void> navigateToDate(DateTime date) async {
    await selectDate(date);
  }

  /// Refresh calendar data
  @override
  Future<void> refresh() async {
    await Future.wait([
      loadMonthData(),
      loadSelectedDayData(),
    ]);
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }

  /// Get calendar grid data for the current month
  List<List<DateTime?>> getCalendarGrid() {
    final monthStart = DateTime(currentMonth.year, currentMonth.month, 1);
    final monthEnd = DateTime(currentMonth.year, currentMonth.month + 1, 0);
    
    // Find the first day of the week for the month
    final firstDayOfWeek = monthStart.weekday % 7; // 0 = Sunday, 1 = Monday, etc.
    
    // Calculate the start date of the calendar grid
    final calendarStart = monthStart.subtract(Duration(days: firstDayOfWeek));
    
    final weeks = <List<DateTime?>>[];
    var currentDate = calendarStart;
    
    // Generate 6 weeks of calendar data
    for (int week = 0; week < 6; week++) {
      final weekDays = <DateTime?>[];
      
      for (int day = 0; day < 7; day++) {
        if (currentDate.month == currentMonth.month) {
          weekDays.add(currentDate);
        } else {
          weekDays.add(null); // Days from other months
        }
        currentDate = currentDate.add(const Duration(days: 1));
      }
      
      weeks.add(weekDays);
      
      // Stop if we've passed the end of the month and filled the week
      if (currentDate.isAfter(monthEnd) && weekDays.last != null) {
        break;
      }
    }
    
    return weeks;
  }
}