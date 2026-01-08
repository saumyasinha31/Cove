import '../../../../core/storage/storage_interface.dart';
import '../../../../core/utils/json_serialization_helper.dart';
import '../models/dashboard_model.dart';
import '../../domain/entities/dashboard_entity.dart';

class DashboardLocalDataSource {
  final StorageInterface storage;
  static const String _keyPrefix = 'dashboard_';

  const DashboardLocalDataSource(this.storage);

  /// Get dashboard data for a specific date
  Future<DashboardModel?> getDashboardData(String date) async {
    final key = _getDashboardKey(date);
    final jsonString = await storage.read<String>(key);
    
    if (jsonString == null) return null;
    
    final jsonMap = JsonSerializationHelper.decodeToMap(jsonString);
    if (jsonMap == null) return null;
    
    return DashboardModel.fromJson(jsonMap);
  }

  /// Save dashboard data for a specific date
  Future<void> saveDashboardData(DashboardModel dashboardModel) async {
    final key = _getDashboardKey(dashboardModel.date);
    final jsonString = JsonSerializationHelper.encodeToJson(dashboardModel.toJson());
    
    if (jsonString != null) {
      await storage.write(key, jsonString);
    }
  }

  /// Update progress for a specific category on a given date
  Future<void> updateProgress(
    String date, 
    String categoryName, 
    int completed, 
    int total,
  ) async {
    // Get existing dashboard data or create new one
    DashboardModel? existingData = await getDashboardData(date);
    
    final percentage = total > 0 ? (completed / total) * 100 : 0.0;
    final newCategoryProgress = CategoryProgressModel(
      categoryName: categoryName,
      completed: completed,
      total: total,
      percentage: percentage,
    );

    if (existingData == null) {
      // Create new dashboard data
      final categoryProgress = <String, CategoryProgress>{
        categoryName: newCategoryProgress,
      };
      
      existingData = DashboardModel(
        date: date,
        categoryProgress: categoryProgress,
        totalTasksCompleted: completed,
        totalTasksPlanned: total,
      );
    } else {
      // Update existing dashboard data
      final updatedCategoryProgress = Map<String, CategoryProgress>.from(existingData.categoryProgress);
      updatedCategoryProgress[categoryName] = newCategoryProgress;
      
      // Recalculate totals
      int totalCompleted = 0;
      int totalPlanned = 0;
      for (final progress in updatedCategoryProgress.values) {
        totalCompleted += progress.completed;
        totalPlanned += progress.total;
      }
      
      existingData = DashboardModel(
        date: date,
        categoryProgress: updatedCategoryProgress,
        totalTasksCompleted: totalCompleted,
        totalTasksPlanned: totalPlanned,
      );
    }

    await saveDashboardData(existingData);
  }

  /// Get all available dashboard dates
  Future<List<String>> getAvailableDates() async {
    final allKeys = await storage.getKeys();
    final dashboardKeys = allKeys.where((key) => key.startsWith(_keyPrefix));
    
    return dashboardKeys
        .map((key) => key.substring(_keyPrefix.length))
        .toList()
      ..sort(); // Sort dates chronologically
  }

  /// Delete dashboard data for a specific date
  Future<void> deleteDashboardData(String date) async {
    final key = _getDashboardKey(date);
    await storage.delete(key);
  }

  /// Clear all dashboard data
  Future<void> clearAllData() async {
    final dates = await getAvailableDates();
    for (final date in dates) {
      await deleteDashboardData(date);
    }
  }

  String _getDashboardKey(String date) => '$_keyPrefix$date';
}