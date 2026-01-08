import '../../domain/entities/resource_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class ResourceModel extends ResourceEntity {
  const ResourceModel({
    required super.id,
    required super.type,
    required super.name,
    required super.content,
    required super.lastUpdated,
  });

  /// Create ResourceModel from ResourceEntity
  factory ResourceModel.fromEntity(ResourceEntity entity) {
    return ResourceModel(
      id: entity.id,
      type: entity.type,
      name: entity.name,
      content: entity.content,
      lastUpdated: entity.lastUpdated,
    );
  }

  /// Create ResourceModel from JSON map
  factory ResourceModel.fromJson(Map<String, dynamic> json) {
    return ResourceModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      type: JsonSerializationHelper.safeGet<String>(json, 'type') ?? '',
      name: JsonSerializationHelper.safeGet<String>(json, 'name') ?? '',
      content: JsonSerializationHelper.safeGet<String>(json, 'content') ?? '',
      lastUpdated: JsonSerializationHelper.safeGet<String>(json, 'lastUpdated') ?? '',
    );
  }

  /// Convert ResourceModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'content': content,
      'lastUpdated': lastUpdated,
    };
  }

  /// Convert to domain entity
  ResourceEntity toEntity() {
    return ResourceEntity(
      id: id,
      type: type,
      name: name,
      content: content,
      lastUpdated: lastUpdated,
    );
  }
}