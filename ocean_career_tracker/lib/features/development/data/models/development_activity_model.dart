import '../../domain/entities/development_activity_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class DevelopmentActivityModel extends DevelopmentActivityEntity {
  const DevelopmentActivityModel({
    required super.id,
    required super.category,
    required super.title,
    required super.description,
    required super.status,
    required super.progress,
    required super.date,
    required super.technologies,
    super.notes,
    super.hoursSpent,
  });

  /// Create DevelopmentActivityModel from DevelopmentActivityEntity
  factory DevelopmentActivityModel.fromEntity(DevelopmentActivityEntity entity) {
    return DevelopmentActivityModel(
      id: entity.id,
      category: entity.category,
      title: entity.title,
      description: entity.description,
      status: entity.status,
      progress: entity.progress,
      date: entity.date,
      technologies: entity.technologies,
      notes: entity.notes,
      hoursSpent: entity.hoursSpent,
    );
  }

  /// Create DevelopmentActivityModel from JSON map
  factory DevelopmentActivityModel.fromJson(Map<String, dynamic> json) {
    final technologiesJson = JsonSerializationHelper.safeGet<List<dynamic>>(json, 'technologies') ?? [];
    final technologies = technologiesJson.map((tech) => tech.toString()).toList();

    return DevelopmentActivityModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      category: JsonSerializationHelper.safeGet<String>(json, 'category') ?? '',
      title: JsonSerializationHelper.safeGet<String>(json, 'title') ?? '',
      description: JsonSerializationHelper.safeGet<String>(json, 'description') ?? '',
      status: JsonSerializationHelper.safeGet<String>(json, 'status') ?? '',
      progress: JsonSerializationHelper.safeGet<double>(json, 'progress') ?? 0.0,
      date: JsonSerializationHelper.safeGet<String>(json, 'date') ?? '',
      technologies: technologies,
      notes: JsonSerializationHelper.safeGet<String?>(json, 'notes'),
      hoursSpent: JsonSerializationHelper.safeGet<int?>(json, 'hoursSpent'),
    );
  }

  /// Convert DevelopmentActivityModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'title': title,
      'description': description,
      'status': status,
      'progress': progress,
      'date': date,
      'technologies': technologies,
      'notes': notes,
      'hoursSpent': hoursSpent,
    };
  }

  /// Convert to domain entity
  DevelopmentActivityEntity toEntity() {
    return DevelopmentActivityEntity(
      id: id,
      category: category,
      title: title,
      description: description,
      status: status,
      progress: progress,
      date: date,
      technologies: technologies,
      notes: notes,
      hoursSpent: hoursSpent,
    );
  }
}