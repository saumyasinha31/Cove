import '../../domain/entities/rating_history_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class RatingHistoryModel extends RatingHistoryEntity {
  const RatingHistoryModel({
    required super.platform,
    required super.history,
  });

  /// Create RatingHistoryModel from RatingHistoryEntity
  factory RatingHistoryModel.fromEntity(RatingHistoryEntity entity) {
    final historyModels = entity.history
        .map((point) => RatingPointModel.fromEntity(point))
        .toList();
    
    return RatingHistoryModel(
      platform: entity.platform,
      history: historyModels,
    );
  }

  /// Create RatingHistoryModel from JSON map
  factory RatingHistoryModel.fromJson(Map<String, dynamic> json) {
    final historyJson = JsonSerializationHelper.safeGet<List<dynamic>>(json, 'history') ?? [];
    final history = historyJson
        .map((pointJson) => RatingPointModel.fromJson(pointJson as Map<String, dynamic>))
        .toList();

    return RatingHistoryModel(
      platform: JsonSerializationHelper.safeGet<String>(json, 'platform') ?? '',
      history: history,
    );
  }

  /// Convert RatingHistoryModel to JSON map
  Map<String, dynamic> toJson() {
    final historyJson = history
        .map((point) => (point as RatingPointModel).toJson())
        .toList();

    return {
      'platform': platform,
      'history': historyJson,
    };
  }

  /// Convert to domain entity
  RatingHistoryEntity toEntity() {
    return RatingHistoryEntity(
      platform: platform,
      history: history,
    );
  }
}

class RatingPointModel extends RatingPoint {
  const RatingPointModel({
    required super.date,
    required super.rating,
  });

  /// Create RatingPointModel from RatingPoint entity
  factory RatingPointModel.fromEntity(RatingPoint entity) {
    return RatingPointModel(
      date: entity.date,
      rating: entity.rating,
    );
  }

  /// Create RatingPointModel from JSON map
  factory RatingPointModel.fromJson(Map<String, dynamic> json) {
    return RatingPointModel(
      date: JsonSerializationHelper.safeGet<String>(json, 'date') ?? '',
      rating: JsonSerializationHelper.safeGet<int>(json, 'rating') ?? 0,
    );
  }

  /// Convert RatingPointModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'rating': rating,
    };
  }

  /// Convert to domain entity
  RatingPoint toEntity() {
    return RatingPoint(
      date: date,
      rating: rating,
    );
  }
}