import 'package:get/get.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../domain/usecases/get_dashboard_data_usecase.dart';
import '../../domain/usecases/update_progress_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class DashboardController extends GetxController {
  final GetDashboardDataUseCase getDashboardDataUseCase;
  final UpdateProgressUseCase updateProgressUseCase;

  DashboardController({
    required this.getDashboardDataUseCase,
    required this.updateProgressUseCase,
  });

  // Observable state
  final _dashboardData = Rxn<DashboardEntity>();
  final _selectedDate = DateTime.now().obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Getters
  DashboardEntity? get dashboardData => _dashboardData.value;
  DateTime get selectedDate => _selectedDate.value;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;

  // Computed properties
  String get formattedSelectedDate => app_date_utils.DateUtils.formatDate(selectedDate);
  String get selectedDateISO => app_date_utils.DateUtils.formatDateISO(selectedDate);
  bool get isToday => app_date_utils.DateUtils.isToday(selectedDate);
  
  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }
  
  double get overallProgress {
    if (dashboardData == null || dashboardData!.totalTasksPlanned == 0) return 0.0;
    return (dashboardData!.totalTasksCompleted / dashboardData!.totalTasksPlanned) * 100;
  }

  List<CategoryProgress> get categoryProgressList {
    return dashboardData?.categoryProgress.values.toList() ?? [];
  }

  StreakEntity get streakData {
    return dashboardData?.streak ?? const StreakEntity(
      currentStreak: 0,
      streakType: 'Day Streak',
      description: 'Start your journey today',
      progress: 0.0,
    );
  }

  WeeklyProgressEntity get weeklyProgressData {
    return dashboardData?.weeklyProgress ?? WeeklyProgressEntity(
      dailyProgress: {
        'Mon': 0,
        'Tue': 0,
        'Wed': 0,
        'Thu': 0,
        'Fri': 0,
        'Sat': 0,
        'Sun': 0,
      },
      currentWeek: 'Week ${_getWeekNumber()}',
    );
  }

  int _getWeekNumber() {
    final now = DateTime.now();
    final startOfYear = DateTime(now.year, 1, 1);
    final daysSinceStartOfYear = now.difference(startOfYear).inDays;
    return (daysSinceStartOfYear / 7).ceil();
  }

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  /// Load dashboard data for the selected date
  Future<void> loadDashboardData() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final data = await getDashboardDataUseCase(selectedDateISO);
      _dashboardData.value = data;
    } catch (e) {
      _error.value = 'Failed to load dashboard data: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Update progress for a specific category
  Future<void> updateCategoryProgress({
    required String categoryName,
    required int completed,
    required int total,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await updateProgressUseCase(
        date: selectedDateISO,
        categoryName: categoryName,
        completed: completed,
        total: total,
      );

      // Reload data to reflect changes
      await loadDashboardData();
    } catch (e) {
      _error.value = 'Failed to update progress: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Change the selected date and reload data
  Future<void> changeDate(DateTime newDate) async {
    if (app_date_utils.DateUtils.isSameDay(newDate, selectedDate)) return;
    
    _selectedDate.value = newDate;
    await loadDashboardData();
  }

  /// Go to today's date
  Future<void> goToToday() async {
    await changeDate(DateTime.now());
  }

  /// Go to previous day
  Future<void> goToPreviousDay() async {
    final previousDay = selectedDate.subtract(const Duration(days: 1));
    await changeDate(previousDay);
  }

  /// Go to next day
  Future<void> goToNextDay() async {
    final nextDay = selectedDate.add(const Duration(days: 1));
    await changeDate(nextDay);
  }

  /// Refresh dashboard data
  @override
  Future<void> refresh() async {
    await loadDashboardData();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }
}