import '../../domain/entities/interview_question_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class InterviewQuestionModel extends InterviewQuestionEntity {
  const InterviewQuestionModel({
    required super.id,
    required super.question,
    required super.category,
    required super.difficulty,
    required super.reviewed,
    super.answer,
    super.notes,
    required super.dateAdded,
  });

  /// Create InterviewQuestionModel from InterviewQuestionEntity
  factory InterviewQuestionModel.fromEntity(InterviewQuestionEntity entity) {
    return InterviewQuestionModel(
      id: entity.id,
      question: entity.question,
      category: entity.category,
      difficulty: entity.difficulty,
      reviewed: entity.reviewed,
      answer: entity.answer,
      notes: entity.notes,
      dateAdded: entity.dateAdded,
    );
  }

  /// Create InterviewQuestionModel from JSON map
  factory InterviewQuestionModel.fromJson(Map<String, dynamic> json) {
    return InterviewQuestionModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      question: JsonSerializationHelper.safeGet<String>(json, 'question') ?? '',
      category: JsonSerializationHelper.safeGet<String>(json, 'category') ?? '',
      difficulty: JsonSerializationHelper.safeGet<String>(json, 'difficulty') ?? '',
      reviewed: JsonSerializationHelper.safeGet<bool>(json, 'reviewed') ?? false,
      answer: JsonSerializationHelper.safeGet<String?>(json, 'answer'),
      notes: JsonSerializationHelper.safeGet<String?>(json, 'notes'),
      dateAdded: JsonSerializationHelper.safeGet<String>(json, 'dateAdded') ?? '',
    );
  }

  /// Convert InterviewQuestionModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'category': category,
      'difficulty': difficulty,
      'reviewed': reviewed,
      'answer': answer,
      'notes': notes,
      'dateAdded': dateAdded,
    };
  }

  /// Convert to domain entity
  InterviewQuestionEntity toEntity() {
    return InterviewQuestionEntity(
      id: id,
      question: question,
      category: category,
      difficulty: difficulty,
      reviewed: reviewed,
      answer: answer,
      notes: notes,
      dateAdded: dateAdded,
    );
  }
}