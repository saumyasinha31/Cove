import '../../domain/entities/project_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class ProjectModel extends ProjectEntity {
  const ProjectModel({
    required super.id,
    required super.name,
    required super.description,
    required super.status,
    required super.progress,
    required super.startDate,
    super.endDate,
    required super.technologies,
    super.repositoryUrl,
  });

  /// Create ProjectModel from ProjectEntity
  factory ProjectModel.fromEntity(ProjectEntity entity) {
    return ProjectModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      status: entity.status,
      progress: entity.progress,
      startDate: entity.startDate,
      endDate: entity.endDate,
      technologies: entity.technologies,
      repositoryUrl: entity.repositoryUrl,
    );
  }

  /// Create ProjectModel from JSON map
  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    final technologiesJson = JsonSerializationHelper.safeGet<List<dynamic>>(json, 'technologies') ?? [];
    final technologies = technologiesJson.map((tech) => tech.toString()).toList();

    return ProjectModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      name: JsonSerializationHelper.safeGet<String>(json, 'name') ?? '',
      description: JsonSerializationHelper.safeGet<String>(json, 'description') ?? '',
      status: JsonSerializationHelper.safeGet<String>(json, 'status') ?? '',
      progress: JsonSerializationHelper.safeGet<double>(json, 'progress') ?? 0.0,
      startDate: JsonSerializationHelper.safeGet<String>(json, 'startDate') ?? '',
      endDate: JsonSerializationHelper.safeGet<String?>(json, 'endDate'),
      technologies: technologies,
      repositoryUrl: JsonSerializationHelper.safeGet<String?>(json, 'repositoryUrl'),
    );
  }

  /// Convert ProjectModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'status': status,
      'progress': progress,
      'startDate': startDate,
      'endDate': endDate,
      'technologies': technologies,
      'repositoryUrl': repositoryUrl,
    };
  }

  /// Convert to domain entity
  ProjectEntity toEntity() {
    return ProjectEntity(
      id: id,
      name: name,
      description: description,
      status: status,
      progress: progress,
      startDate: startDate,
      endDate: endDate,
      technologies: technologies,
      repositoryUrl: repositoryUrl,
    );
  }
}