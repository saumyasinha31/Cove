class DayEntryEntity {
  final String date; // ISO 8601 format
  final Map<String, List<ActivityEntry>> categoryActivities;
  final int totalActivities;
  final String? notes;
  
  const DayEntryEntity({
    required this.date,
    required this.categoryActivities,
    required this.totalActivities,
    this.notes,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is DayEntryEntity &&
        other.date == date &&
        _mapEquals(other.categoryActivities, categoryActivities) &&
        other.totalActivities == totalActivities &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return date.hashCode ^
        categoryActivities.hashCode ^
        totalActivities.hashCode ^
        (notes?.hashCode ?? 0);
  }

  bool _mapEquals(Map<String, List<ActivityEntry>> map1, Map<String, List<ActivityEntry>> map2) {
    if (map1.length != map2.length) return false;
    for (final key in map1.keys) {
      if (!map2.containsKey(key)) return false;
      final list1 = map1[key]!;
      final list2 = map2[key]!;
      if (list1.length != list2.length) return false;
      for (int i = 0; i < list1.length; i++) {
        if (list1[i] != list2[i]) return false;
      }
    }
    return true;
  }
}

class ActivityEntry {
  final String id;
  final String title;
  final String description;
  final bool completed;
  final String timestamp; // ISO 8601 format
  
  const ActivityEntry({
    required this.id,
    required this.title,
    required this.description,
    required this.completed,
    required this.timestamp,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is ActivityEntry &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.completed == completed &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        description.hashCode ^
        completed.hashCode ^
        timestamp.hashCode;
  }
}