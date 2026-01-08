import '../../domain/entities/problem_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class ProblemModel extends ProblemEntity {
  const ProblemModel({
    required super.id,
    required super.title,
    required super.platform,
    required super.difficulty,
    required super.date,
    required super.tags,
    super.notes,
  });

  /// Create ProblemModel from ProblemEntity
  factory ProblemModel.fromEntity(ProblemEntity entity) {
    return ProblemModel(
      id: entity.id,
      title: entity.title,
      platform: entity.platform,
      difficulty: entity.difficulty,
      date: entity.date,
      tags: entity.tags,
      notes: entity.notes,
    );
  }

  /// Create ProblemModel from JSON map
  factory ProblemModel.fromJson(Map<String, dynamic> json) {
    final tagsJson = JsonSerializationHelper.safeGet<List<dynamic>>(json, 'tags') ?? [];
    final tags = tagsJson.map((tag) => tag.toString()).toList();

    return ProblemModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      title: JsonSerializationHelper.safeGet<String>(json, 'title') ?? '',
      platform: JsonSerializationHelper.safeGet<String>(json, 'platform') ?? '',
      difficulty: JsonSerializationHelper.safeGet<String>(json, 'difficulty') ?? '',
      date: JsonSerializationHelper.safeGet<String>(json, 'date') ?? '',
      tags: tags,
      notes: JsonSerializationHelper.safeGet<String?>(json, 'notes'),
    );
  }

  /// Convert ProblemModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'platform': platform,
      'difficulty': difficulty,
      'date': date,
      'tags': tags,
      'notes': notes,
    };
  }

  /// Convert to domain entity
  ProblemEntity toEntity() {
    return ProblemEntity(
      id: id,
      title: title,
      platform: platform,
      difficulty: difficulty,
      date: date,
      tags: tags,
      notes: notes,
    );
  }
}