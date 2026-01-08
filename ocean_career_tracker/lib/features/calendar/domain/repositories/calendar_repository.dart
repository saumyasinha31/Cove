import '../entities/day_entry_entity.dart';

abstract class CalendarRepository {
  /// Retrieves day entry data for a specific date
  Future<DayEntryEntity?> getDayEntry(String date);
  
  /// Retrieves day entries for a date range
  Future<List<DayEntryEntity>> getDayEntries(String startDate, String endDate);
  
  /// Saves a day entry
  Future<void> saveDayEntry(DayEntryEntity dayEntry);
  
  /// Updates a day entry
  Future<void> updateDayEntry(DayEntryEntity dayEntry);
  
  /// Deletes a day entry
  Future<void> deleteDayEntry(String date);
  
  /// Gets all available dates with entries
  Future<List<String>> getAvailableDates();
  
  /// Adds an activity to a specific date and category
  Future<void> addActivity(String date, String category, ActivityEntry activity);
  
  /// Updates an activity
  Future<void> updateActivity(String date, String category, ActivityEntry activity);
  
  /// Removes an activity
  Future<void> removeActivity(String date, String category, String activityId);
}