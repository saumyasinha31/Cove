import '../../../../core/storage/storage_interface.dart';
import '../../../../core/utils/json_serialization_helper.dart';
import '../models/day_entry_model.dart';
import '../../domain/entities/day_entry_entity.dart';

class CalendarLocalDataSource {
  final StorageInterface storage;
  static const String _keyPrefix = 'calendar_';

  const CalendarLocalDataSource(this.storage);

  /// Get day entry data for a specific date
  Future<DayEntryModel?> getDayEntry(String date) async {
    final key = _getDayEntryKey(date);
    final jsonString = await storage.read<String>(key);
    
    if (jsonString == null) return null;
    
    final jsonMap = JsonSerializationHelper.decodeToMap(jsonString);
    if (jsonMap == null) return null;
    
    return DayEntryModel.fromJson(jsonMap);
  }

  /// Get day entries for a date range
  Future<List<DayEntryModel>> getDayEntries(String startDate, String endDate) async {
    final allDates = await getAvailableDates();
    final filteredDates = allDates.where((date) {
      return date.compareTo(startDate) >= 0 && date.compareTo(endDate) <= 0;
    }).toList();

    final dayEntries = <DayEntryModel>[];
    for (final date in filteredDates) {
      final dayEntry = await getDayEntry(date);
      if (dayEntry != null) {
        dayEntries.add(dayEntry);
      }
    }

    return dayEntries;
  }

  /// Save day entry data for a specific date
  Future<void> saveDayEntry(DayEntryModel dayEntry) async {
    final key = _getDayEntryKey(dayEntry.date);
    final jsonString = JsonSerializationHelper.encodeToJson(dayEntry.toJson());
    
    if (jsonString != null) {
      await storage.write(key, jsonString);
    }
  }

  /// Update day entry data for a specific date
  Future<void> updateDayEntry(DayEntryModel dayEntry) async {
    await saveDayEntry(dayEntry); // Same as save for local storage
  }

  /// Delete day entry data for a specific date
  Future<void> deleteDayEntry(String date) async {
    final key = _getDayEntryKey(date);
    await storage.delete(key);
  }

  /// Get all available dates with day entries
  Future<List<String>> getAvailableDates() async {
    final allKeys = await storage.getKeys();
    final calendarKeys = allKeys.where((key) => key.startsWith(_keyPrefix));
    
    return calendarKeys
        .map((key) => key.substring(_keyPrefix.length))
        .toList()
      ..sort(); // Sort dates chronologically
  }

  /// Add an activity to a specific date and category
  Future<void> addActivity(String date, String category, ActivityEntry activity) async {
    DayEntryModel? existingEntry = await getDayEntry(date);
    
    if (existingEntry == null) {
      // Create new day entry
      final categoryActivities = <String, List<ActivityEntry>>{
        category: [activity],
      };
      
      existingEntry = DayEntryModel(
        date: date,
        categoryActivities: categoryActivities,
        totalActivities: 1,
      );
    } else {
      // Update existing day entry
      final updatedCategoryActivities = Map<String, List<ActivityEntry>>.from(existingEntry.categoryActivities);
      
      if (updatedCategoryActivities.containsKey(category)) {
        updatedCategoryActivities[category] = [...updatedCategoryActivities[category]!, activity];
      } else {
        updatedCategoryActivities[category] = [activity];
      }
      
      // Recalculate total activities
      int totalActivities = 0;
      for (final activities in updatedCategoryActivities.values) {
        totalActivities += activities.length;
      }
      
      existingEntry = DayEntryModel(
        date: date,
        categoryActivities: updatedCategoryActivities,
        totalActivities: totalActivities,
        notes: existingEntry.notes,
      );
    }

    await saveDayEntry(existingEntry);
  }

  /// Update an activity in a specific date and category
  Future<void> updateActivity(String date, String category, ActivityEntry activity) async {
    final existingEntry = await getDayEntry(date);
    if (existingEntry == null) return;

    final updatedCategoryActivities = Map<String, List<ActivityEntry>>.from(existingEntry.categoryActivities);
    
    if (updatedCategoryActivities.containsKey(category)) {
      final activities = updatedCategoryActivities[category]!;
      final activityIndex = activities.indexWhere((a) => a.id == activity.id);
      
      if (activityIndex != -1) {
        activities[activityIndex] = activity;
        updatedCategoryActivities[category] = activities;
        
        final updatedEntry = DayEntryModel(
          date: date,
          categoryActivities: updatedCategoryActivities,
          totalActivities: existingEntry.totalActivities,
          notes: existingEntry.notes,
        );
        
        await saveDayEntry(updatedEntry);
      }
    }
  }

  /// Remove an activity from a specific date and category
  Future<void> removeActivity(String date, String category, String activityId) async {
    final existingEntry = await getDayEntry(date);
    if (existingEntry == null) return;

    final updatedCategoryActivities = Map<String, List<ActivityEntry>>.from(existingEntry.categoryActivities);
    
    if (updatedCategoryActivities.containsKey(category)) {
      final activities = updatedCategoryActivities[category]!;
      activities.removeWhere((activity) => activity.id == activityId);
      
      if (activities.isEmpty) {
        updatedCategoryActivities.remove(category);
      } else {
        updatedCategoryActivities[category] = activities;
      }
      
      // Recalculate total activities
      int totalActivities = 0;
      for (final activities in updatedCategoryActivities.values) {
        totalActivities += activities.length;
      }
      
      final updatedEntry = DayEntryModel(
        date: date,
        categoryActivities: updatedCategoryActivities,
        totalActivities: totalActivities,
        notes: existingEntry.notes,
      );
      
      await saveDayEntry(updatedEntry);
    }
  }

  /// Clear all calendar data
  Future<void> clearAllData() async {
    final dates = await getAvailableDates();
    for (final date in dates) {
      await deleteDayEntry(date);
    }
  }

  String _getDayEntryKey(String date) => '$_keyPrefix$date';
}