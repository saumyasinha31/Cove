import '../entities/dashboard_entity.dart';

abstract class DashboardRepository {
  /// Retrieves dashboard data for a specific date
  Future<DashboardEntity?> getDashboardData(String date);
  
  /// Updates progress for a specific category on a given date
  Future<void> updateProgress(String date, String categoryName, int completed, int total);
  
  /// Saves complete dashboard data for a date
  Future<void> saveDashboardData(DashboardEntity dashboardEntity);
  
  /// Gets all available dashboard dates
  Future<List<String>> getAvailableDates();
}