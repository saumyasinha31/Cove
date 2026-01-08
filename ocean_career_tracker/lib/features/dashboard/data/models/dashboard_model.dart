import '../../domain/entities/dashboard_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class DashboardModel extends DashboardEntity {
  const DashboardModel({
    required super.date,
    required super.categoryProgress,
    required super.totalTasksCompleted,
    required super.totalTasksPlanned,
  });

  /// Create DashboardModel from DashboardEntity
  factory DashboardModel.fromEntity(DashboardEntity entity) {
    return DashboardModel(
      date: entity.date,
      categoryProgress: entity.categoryProgress.map(
        (key, value) => MapEntry(key, CategoryProgressModel.fromEntity(value)),
      ),
      totalTasksCompleted: entity.totalTasksCompleted,
      totalTasksPlanned: entity.totalTasksPlanned,
    );
  }

  /// Create DashboardModel from JSON map
  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    final categoryProgressJson = JsonSerializationHelper.safeGet<Map<String, dynamic>>(
      json, 
      'categoryProgress', 
      <String, dynamic>{},
    ) ?? <String, dynamic>{};

    final categoryProgress = <String, CategoryProgress>{};
    for (final entry in categoryProgressJson.entries) {
      final progressData = entry.value as Map<String, dynamic>;
      categoryProgress[entry.key] = CategoryProgressModel.fromJson(progressData);
    }

    return DashboardModel(
      date: JsonSerializationHelper.safeGet<String>(json, 'date') ?? '',
      categoryProgress: categoryProgress,
      totalTasksCompleted: JsonSerializationHelper.safeGet<int>(json, 'totalTasksCompleted') ?? 0,
      totalTasksPlanned: JsonSerializationHelper.safeGet<int>(json, 'totalTasksPlanned') ?? 0,
    );
  }

  /// Convert DashboardModel to JSON map
  Map<String, dynamic> toJson() {
    final categoryProgressJson = <String, dynamic>{};
    for (final entry in categoryProgress.entries) {
      final model = entry.value is CategoryProgressModel 
          ? entry.value as CategoryProgressModel
          : CategoryProgressModel.fromEntity(entry.value);
      categoryProgressJson[entry.key] = model.toJson();
    }

    return {
      'date': date,
      'categoryProgress': categoryProgressJson,
      'totalTasksCompleted': totalTasksCompleted,
      'totalTasksPlanned': totalTasksPlanned,
    };
  }

  /// Convert to domain entity
  DashboardEntity toEntity() {
    return DashboardEntity(
      date: date,
      categoryProgress: categoryProgress,
      totalTasksCompleted: totalTasksCompleted,
      totalTasksPlanned: totalTasksPlanned,
    );
  }
}

class CategoryProgressModel extends CategoryProgress {
  const CategoryProgressModel({
    required super.categoryName,
    required super.completed,
    required super.total,
    required super.percentage,
  });

  /// Create CategoryProgressModel from CategoryProgress entity
  factory CategoryProgressModel.fromEntity(CategoryProgress entity) {
    return CategoryProgressModel(
      categoryName: entity.categoryName,
      completed: entity.completed,
      total: entity.total,
      percentage: entity.percentage,
    );
  }

  /// Create CategoryProgressModel from JSON map
  factory CategoryProgressModel.fromJson(Map<String, dynamic> json) {
    return CategoryProgressModel(
      categoryName: JsonSerializationHelper.safeGet<String>(json, 'categoryName') ?? '',
      completed: JsonSerializationHelper.safeGet<int>(json, 'completed') ?? 0,
      total: JsonSerializationHelper.safeGet<int>(json, 'total') ?? 0,
      percentage: JsonSerializationHelper.safeGet<double>(json, 'percentage') ?? 0.0,
    );
  }

  /// Convert CategoryProgressModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'categoryName': categoryName,
      'completed': completed,
      'total': total,
      'percentage': percentage,
    };
  }

  /// Convert to domain entity
  CategoryProgress toEntity() {
    return CategoryProgress(
      categoryName: categoryName,
      completed: completed,
      total: total,
      percentage: percentage,
    );
  }
}