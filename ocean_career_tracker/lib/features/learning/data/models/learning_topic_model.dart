import '../../domain/entities/learning_topic_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class LearningTopicModel extends LearningTopicEntity {
  const LearningTopicModel({
    required super.id,
    required super.subject,
    required super.topicName,
    required super.completed,
    super.notes,
    super.completedDate,
  });

  /// Create LearningTopicModel from LearningTopicEntity
  factory LearningTopicModel.fromEntity(LearningTopicEntity entity) {
    return LearningTopicModel(
      id: entity.id,
      subject: entity.subject,
      topicName: entity.topicName,
      completed: entity.completed,
      notes: entity.notes,
      completedDate: entity.completedDate,
    );
  }

  /// Create LearningTopicModel from JSON map
  factory LearningTopicModel.fromJson(Map<String, dynamic> json) {
    return LearningTopicModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      subject: JsonSerializationHelper.safeGet<String>(json, 'subject') ?? '',
      topicName: JsonSerializationHelper.safeGet<String>(json, 'topicName') ?? '',
      completed: JsonSerializationHelper.safeGet<bool>(json, 'completed') ?? false,
      notes: JsonSerializationHelper.safeGet<String?>(json, 'notes'),
      completedDate: JsonSerializationHelper.safeGet<String?>(json, 'completedDate'),
    );
  }

  /// Convert LearningTopicModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subject,
      'topicName': topicName,
      'completed': completed,
      'notes': notes,
      'completedDate': completedDate,
    };
  }

  /// Convert to domain entity
  LearningTopicEntity toEntity() {
    return LearningTopicEntity(
      id: id,
      subject: subject,
      topicName: topicName,
      completed: completed,
      notes: notes,
      completedDate: completedDate,
    );
  }
}