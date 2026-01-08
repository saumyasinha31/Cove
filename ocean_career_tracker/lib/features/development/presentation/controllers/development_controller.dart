import 'package:get/get.dart';
import '../../domain/entities/development_activity_entity.dart';
import '../../domain/usecases/create_development_activity_usecase.dart';
import '../../domain/usecases/get_all_development_activities_usecase.dart';
import '../../domain/usecases/get_activities_by_category_usecase.dart';
import '../../domain/usecases/update_development_activity_usecase.dart';
import '../../domain/usecases/delete_development_activity_usecase.dart';
import '../../domain/usecases/get_development_progress_usecase.dart';
import '../../domain/usecases/get_development_stats_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class DevelopmentController extends GetxController {
  final CreateDevelopmentActivityUseCase createActivityUseCase;
  final GetAllDevelopmentActivitiesUseCase getAllActivitiesUseCase;
  final GetActivitiesByCategoryUseCase getActivitiesByCategoryUseCase;
  final UpdateDevelopmentActivityUseCase updateActivityUseCase;
  final DeleteDevelopmentActivityUseCase deleteActivityUseCase;
  final GetDevelopmentProgressUseCase getProgressUseCase;
  final GetDevelopmentStatsUseCase getStatsUseCase;

  DevelopmentController({
    required this.createActivityUseCase,
    required this.getAllActivitiesUseCase,
    required this.getActivitiesByCategoryUseCase,
    required this.updateActivityUseCase,
    required this.deleteActivityUseCase,
    required this.getProgressUseCase,
    required this.getStatsUseCase,
  });

  // Observable state
  final _activities = <DevelopmentActivityEntity>[].obs;
  final _categoryProgress = <String, double>{}.obs;
  final _developmentStats = <String, dynamic>{}.obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Form state
  final _selectedCategory = 'Backend'.obs;
  final _selectedActivity = Rxn<DevelopmentActivityEntity>();

  // Getters
  List<DevelopmentActivityEntity> get activities => _activities;
  Map<String, double> get categoryProgress => _categoryProgress;
  Map<String, dynamic> get developmentStats => _developmentStats;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
  String get selectedCategory => _selectedCategory.value;
  DevelopmentActivityEntity? get selectedActivity => _selectedActivity.value;

  // Category options
  final List<String> categoryOptions = ['Backend', 'Frontend', 'Android'];
  
  // Status options
  final List<String> statusOptions = ['Not Started', 'In Progress', 'Completed'];

  // Computed properties
  List<DevelopmentActivityEntity> get backendActivities {
    return activities.where((activity) => activity.category == 'Backend').toList();
  }

  List<DevelopmentActivityEntity> get frontendActivities {
    return activities.where((activity) => activity.category == 'Frontend').toList();
  }

  List<DevelopmentActivityEntity> get androidActivities {
    return activities.where((activity) => activity.category == 'Android').toList();
  }

  List<DevelopmentActivityEntity> get recentActivities {
    final sortedActivities = List<DevelopmentActivityEntity>.from(activities);
    sortedActivities.sort((a, b) => b.date.compareTo(a.date));
    return sortedActivities.take(10).toList();
  }

  List<DevelopmentActivityEntity> get inProgressActivities {
    return activities.where((activity) => activity.status == 'In Progress').toList();
  }

  List<DevelopmentActivityEntity> get completedActivities {
    return activities.where((activity) => activity.status == 'Completed').toList();
  }

  double get overallProgress {
    if (activities.isEmpty) return 0.0;
    final totalProgress = activities.fold<double>(0.0, (sum, activity) => sum + activity.progress);
    return (totalProgress / activities.length) * 100;
  }

  int get totalActivitiesCount => activities.length;

  int get totalHoursSpent {
    return activities.fold<int>(0, (sum, activity) => sum + (activity.hoursSpent ?? 0));
  }

  @override
  void onInit() {
    super.onInit();
    loadActivities();
  }

  /// Load all development activities
  Future<void> loadActivities() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final activitiesList = await getAllActivitiesUseCase();
      _activities.value = activitiesList;

      // Load progress by category
      final progress = await getProgressUseCase();
      _categoryProgress.value = progress;

      // Load development statistics
      final stats = await getStatsUseCase();
      _developmentStats.value = stats;
    } catch (e) {
      _error.value = 'Failed to load development activities: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Create a new development activity
  Future<void> createActivity({
    required String category,
    required String title,
    required String description,
    required String status,
    required double progress,
    required List<String> technologies,
    String? notes,
    int? hoursSpent,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final activity = DevelopmentActivityEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        category: category,
        title: title,
        description: description,
        status: status,
        progress: progress,
        date: app_date_utils.DateUtils.formatDateISO(DateTime.now()),
        technologies: technologies,
        notes: notes,
        hoursSpent: hoursSpent,
      );

      await createActivityUseCase(activity);
      _activities.add(activity);

      // Update progress and statistics
      await _updateProgressAndStats();

      Get.snackbar(
        'Success',
        'Development activity created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to create activity: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to create development activity',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Update an existing development activity
  Future<void> updateActivity(DevelopmentActivityEntity activity) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await updateActivityUseCase(activity);
      
      // Update local list
      final index = _activities.indexWhere((a) => a.id == activity.id);
      if (index != -1) {
        _activities[index] = activity;
      }

      // Update progress and statistics
      await _updateProgressAndStats();

      Get.snackbar(
        'Success',
        'Development activity updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to update activity: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to update development activity',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Delete a development activity
  Future<void> deleteActivity(String id) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await deleteActivityUseCase(id);
      _activities.removeWhere((activity) => activity.id == id);

      // Update progress and statistics
      await _updateProgressAndStats();

      Get.snackbar(
        'Success',
        'Development activity deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to delete activity: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to delete development activity',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Get activities by category
  List<DevelopmentActivityEntity> getActivitiesByCategory(String category) {
    return activities.where((activity) => activity.category == category).toList();
  }

  /// Set selected category
  void setSelectedCategory(String category) {
    _selectedCategory.value = category;
  }

  /// Set selected activity
  void setSelectedActivity(DevelopmentActivityEntity? activity) {
    _selectedActivity.value = activity;
  }

  /// Update activity progress
  Future<void> updateActivityProgress(String id, double progress) async {
    final activity = activities.firstWhereOrNull((a) => a.id == id);
    if (activity != null) {
      final updatedActivity = activity.copyWith(progress: progress);
      await updateActivity(updatedActivity);
    }
  }

  /// Update activity status
  Future<void> updateActivityStatus(String id, String status) async {
    final activity = activities.firstWhereOrNull((a) => a.id == id);
    if (activity != null) {
      final updatedActivity = activity.copyWith(status: status);
      await updateActivity(updatedActivity);
    }
  }

  /// Get progress for specific category
  double getCategoryProgress(String category) {
    return _categoryProgress[category] ?? 0.0;
  }

  /// Get activity count for specific category
  int getCategoryActivityCount(String category) {
    return activities.where((activity) => activity.category == category).length;
  }

  /// Get hours spent for specific category
  int getCategoryHoursSpent(String category) {
    return activities
        .where((activity) => activity.category == category)
        .fold<int>(0, (sum, activity) => sum + (activity.hoursSpent ?? 0));
  }

  /// Update progress and statistics
  Future<void> _updateProgressAndStats() async {
    try {
      final progress = await getProgressUseCase();
      _categoryProgress.value = progress;

      final stats = await getStatsUseCase();
      _developmentStats.value = stats;
    } catch (e) {
      // Log error but don't show to user as this is background update
      print('Failed to update progress and stats: $e');
    }
  }

  /// Refresh development data
  @override
  Future<void> refresh() async {
    await loadActivities();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }
}