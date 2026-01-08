class DashboardEntity {
  final String date; // ISO 8601 format
  final String greeting; // "Good morning", "Good evening", etc.
  final StreakEntity streak;
  final WeeklyProgressEntity weeklyProgress;
  final Map<String, CategoryProgress> categoryProgress;
  final int totalTasksCompleted;
  final int totalTasksPlanned;
  
  const DashboardEntity({
    required this.date,
    required this.greeting,
    required this.streak,
    required this.weeklyProgress,
    required this.categoryProgress,
    required this.totalTasksCompleted,
    required this.totalTasksPlanned,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is DashboardEntity &&
        other.date == date &&
        other.greeting == greeting &&
        other.streak == streak &&
        other.weeklyProgress == weeklyProgress &&
        _mapEquals(other.categoryProgress, categoryProgress) &&
        other.totalTasksCompleted == totalTasksCompleted &&
        other.totalTasksPlanned == totalTasksPlanned;
  }

  @override
  int get hashCode {
    return date.hashCode ^
        greeting.hashCode ^
        streak.hashCode ^
        weeklyProgress.hashCode ^
        categoryProgress.hashCode ^
        totalTasksCompleted.hashCode ^
        totalTasksPlanned.hashCode;
  }

  bool _mapEquals(Map<String, CategoryProgress> map1, Map<String, CategoryProgress> map2) {
    if (map1.length != map2.length) return false;
    for (final key in map1.keys) {
      if (!map2.containsKey(key) || map1[key] != map2[key]) return false;
    }
    return true;
  }
}

class StreakEntity {
  final int currentStreak;
  final String streakType; // "Day Streak", "Problem Streak", etc.
  final String description; // "Finish Problem Site", etc.
  final double progress; // 0.0 to 1.0 for circular progress
  
  const StreakEntity({
    required this.currentStreak,
    required this.streakType,
    required this.description,
    required this.progress,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is StreakEntity &&
        other.currentStreak == currentStreak &&
        other.streakType == streakType &&
        other.description == description &&
        other.progress == progress;
  }

  @override
  int get hashCode {
    return currentStreak.hashCode ^
        streakType.hashCode ^
        description.hashCode ^
        progress.hashCode;
  }
}

class WeeklyProgressEntity {
  final Map<String, int> dailyProgress; // Day name -> progress value
  final String currentWeek; // Week identifier
  
  const WeeklyProgressEntity({
    required this.dailyProgress,
    required this.currentWeek,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is WeeklyProgressEntity &&
        other.currentWeek == currentWeek &&
        _mapEquals(other.dailyProgress, dailyProgress);
  }

  @override
  int get hashCode {
    return dailyProgress.hashCode ^ currentWeek.hashCode;
  }

  bool _mapEquals(Map<String, int> map1, Map<String, int> map2) {
    if (map1.length != map2.length) return false;
    for (final key in map1.keys) {
      if (!map2.containsKey(key) || map1[key] != map2[key]) return false;
    }
    return true;
  }
}

class CategoryProgress {
  final String categoryName;
  final int completed;
  final int total;
  final double percentage;
  final bool hasCheckmark; // For completed categories
  
  const CategoryProgress({
    required this.categoryName,
    required this.completed,
    required this.total,
    required this.percentage,
    required this.hasCheckmark,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is CategoryProgress &&
        other.categoryName == categoryName &&
        other.completed == completed &&
        other.total == total &&
        other.percentage == percentage &&
        other.hasCheckmark == hasCheckmark;
  }

  @override
  int get hashCode {
    return categoryName.hashCode ^
        completed.hashCode ^
        total.hashCode ^
        percentage.hashCode ^
        hasCheckmark.hashCode;
  }
}