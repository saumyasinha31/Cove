import '../entities/development_activity_entity.dart';

abstract class DevelopmentRepository {
  // Development activity CRUD operations
  Future<void> createActivity(DevelopmentActivityEntity activity);
  Future<List<DevelopmentActivityEntity>> getAllActivities();
  Future<DevelopmentActivityEntity?> getActivityById(String id);
  Future<void> updateActivity(DevelopmentActivityEntity activity);
  Future<void> deleteActivity(String id);

  // Category-specific operations
  Future<List<DevelopmentActivityEntity>> getActivitiesByCategory(String category);
  Future<Map<String, List<DevelopmentActivityEntity>>> getActivitiesGroupedByCategory();
  
  // Progress and statistics
  Future<Map<String, double>> getProgressByCategory();
  Future<Map<String, int>> getActivityCountByCategory();
  Future<Map<String, int>> getActivityCountByStatus();
  Future<int> getTotalHoursSpent();
  Future<Map<String, int>> getHoursSpentByCategory();
}