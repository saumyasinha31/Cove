import '../../../../core/storage/storage_interface.dart';
import '../../../../core/storage/storage_keys.dart';
import '../models/development_activity_model.dart';

class DevelopmentLocalDataSource {
  final StorageInterface storage;

  const DevelopmentLocalDataSource(this.storage);

  // Development activity CRUD operations
  Future<void> saveActivity(DevelopmentActivityModel activity) async {
    final activities = await getAllActivities();
    activities.removeWhere((a) => a.id == activity.id);
    activities.add(activity);
    
    final activitiesJson = activities.map((a) => a.toJson()).toList();
    await storage.write(StorageKeys.developmentActivities, activitiesJson);
  }

  Future<List<DevelopmentActivityModel>> getAllActivities() async {
    final activitiesJson = await storage.read<List<dynamic>>(StorageKeys.developmentActivities);
    if (activitiesJson == null) return [];
    
    return activitiesJson
        .map((json) => DevelopmentActivityModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<DevelopmentActivityModel?> getActivityById(String id) async {
    final activities = await getAllActivities();
    try {
      return activities.firstWhere((activity) => activity.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteActivity(String id) async {
    final activities = await getAllActivities();
    activities.removeWhere((a) => a.id == id);
    
    final activitiesJson = activities.map((a) => a.toJson()).toList();
    await storage.write(StorageKeys.developmentActivities, activitiesJson);
  }

  // Category-specific operations
  Future<List<DevelopmentActivityModel>> getActivitiesByCategory(String category) async {
    final allActivities = await getAllActivities();
    return allActivities.where((activity) => activity.category == category).toList();
  }

  Future<Map<String, List<DevelopmentActivityModel>>> getActivitiesGroupedByCategory() async {
    final activities = await getAllActivities();
    final grouped = <String, List<DevelopmentActivityModel>>{};
    
    for (final activity in activities) {
      if (!grouped.containsKey(activity.category)) {
        grouped[activity.category] = [];
      }
      grouped[activity.category]!.add(activity);
    }
    
    return grouped;
  }

  // Progress and statistics
  Future<Map<String, double>> getProgressByCategory() async {
    final activities = await getAllActivities();
    final categoryProgress = <String, double>{};
    final categoryCounts = <String, int>{};
    
    for (final activity in activities) {
      categoryProgress[activity.category] = (categoryProgress[activity.category] ?? 0.0) + activity.progress;
      categoryCounts[activity.category] = (categoryCounts[activity.category] ?? 0) + 1;
    }
    
    // Calculate average progress per category
    for (final category in categoryProgress.keys) {
      final count = categoryCounts[category] ?? 1;
      categoryProgress[category] = categoryProgress[category]! / count;
    }
    
    return categoryProgress;
  }

  Future<Map<String, int>> getActivityCountByCategory() async {
    final activities = await getAllActivities();
    final stats = <String, int>{};
    
    for (final activity in activities) {
      stats[activity.category] = (stats[activity.category] ?? 0) + 1;
    }
    
    return stats;
  }

  Future<Map<String, int>> getActivityCountByStatus() async {
    final activities = await getAllActivities();
    final stats = <String, int>{};
    
    for (final activity in activities) {
      stats[activity.status] = (stats[activity.status] ?? 0) + 1;
    }
    
    return stats;
  }

  Future<int> getTotalHoursSpent() async {
    final activities = await getAllActivities();
    return activities.fold<int>(0, (sum, activity) => sum + (activity.hoursSpent ?? 0));
  }

  Future<Map<String, int>> getHoursSpentByCategory() async {
    final activities = await getAllActivities();
    final stats = <String, int>{};
    
    for (final activity in activities) {
      final hours = activity.hoursSpent ?? 0;
      stats[activity.category] = (stats[activity.category] ?? 0) + hours;
    }
    
    return stats;
  }
}