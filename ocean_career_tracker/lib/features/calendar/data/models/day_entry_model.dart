import '../../domain/entities/day_entry_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class DayEntryModel extends DayEntryEntity {
  const DayEntryModel({
    required super.date,
    required super.categoryActivities,
    required super.totalActivities,
    super.notes,
  });

  /// Create DayEntryModel from DayEntryEntity
  factory DayEntryModel.fromEntity(DayEntryEntity entity) {
    final categoryActivities = <String, List<ActivityEntry>>{};
    for (final entry in entity.categoryActivities.entries) {
      categoryActivities[entry.key] = entry.value
          .map((activity) => ActivityEntryModel.fromEntity(activity))
          .toList();
    }

    return DayEntryModel(
      date: entity.date,
      categoryActivities: categoryActivities,
      totalActivities: entity.totalActivities,
      notes: entity.notes,
    );
  }

  /// Create DayEntryModel from JSON map
  factory DayEntryModel.fromJson(Map<String, dynamic> json) {
    final categoryActivitiesJson = JsonSerializationHelper.safeGet<Map<String, dynamic>>(
      json, 
      'categoryActivities', 
      <String, dynamic>{},
    ) ?? <String, dynamic>{};

    final categoryActivities = <String, List<ActivityEntry>>{};
    for (final entry in categoryActivitiesJson.entries) {
      final activitiesData = entry.value as List<dynamic>;
      categoryActivities[entry.key] = activitiesData
          .map((activityJson) => ActivityEntryModel.fromJson(activityJson as Map<String, dynamic>))
          .toList();
    }

    return DayEntryModel(
      date: JsonSerializationHelper.safeGet<String>(json, 'date') ?? '',
      categoryActivities: categoryActivities,
      totalActivities: JsonSerializationHelper.safeGet<int>(json, 'totalActivities') ?? 0,
      notes: JsonSerializationHelper.safeGet<String>(json, 'notes'),
    );
  }

  /// Convert DayEntryModel to JSON map
  Map<String, dynamic> toJson() {
    final categoryActivitiesJson = <String, dynamic>{};
    for (final entry in categoryActivities.entries) {
      categoryActivitiesJson[entry.key] = entry.value
          .map((activity) {
            final model = activity is ActivityEntryModel 
                ? activity
                : ActivityEntryModel.fromEntity(activity);
            return model.toJson();
          })
          .toList();
    }

    return {
      'date': date,
      'categoryActivities': categoryActivitiesJson,
      'totalActivities': totalActivities,
      'notes': notes,
    };
  }

  /// Convert to domain entity
  DayEntryEntity toEntity() {
    return DayEntryEntity(
      date: date,
      categoryActivities: categoryActivities,
      totalActivities: totalActivities,
      notes: notes,
    );
  }
}

class ActivityEntryModel extends ActivityEntry {
  const ActivityEntryModel({
    required super.id,
    required super.title,
    required super.description,
    required super.completed,
    required super.timestamp,
  });

  /// Create ActivityEntryModel from ActivityEntry entity
  factory ActivityEntryModel.fromEntity(ActivityEntry entity) {
    return ActivityEntryModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      completed: entity.completed,
      timestamp: entity.timestamp,
    );
  }

  /// Create ActivityEntryModel from JSON map
  factory ActivityEntryModel.fromJson(Map<String, dynamic> json) {
    return ActivityEntryModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      title: JsonSerializationHelper.safeGet<String>(json, 'title') ?? '',
      description: JsonSerializationHelper.safeGet<String>(json, 'description') ?? '',
      completed: JsonSerializationHelper.safeGet<bool>(json, 'completed') ?? false,
      timestamp: JsonSerializationHelper.safeGet<String>(json, 'timestamp') ?? '',
    );
  }

  /// Convert ActivityEntryModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'completed': completed,
      'timestamp': timestamp,
    };
  }

  /// Convert to domain entity
  ActivityEntry toEntity() {
    return ActivityEntry(
      id: id,
      title: title,
      description: description,
      completed: completed,
      timestamp: timestamp,
    );
  }
}