import '../../domain/entities/contest_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class ContestModel extends ContestEntity {
  const ContestModel({
    required super.id,
    required super.name,
    required super.platform,
    required super.date,
    required super.rank,
    required super.ratingChange,
    required super.newRating,
  });

  /// Create ContestModel from ContestEntity
  factory ContestModel.fromEntity(ContestEntity entity) {
    return ContestModel(
      id: entity.id,
      name: entity.name,
      platform: entity.platform,
      date: entity.date,
      rank: entity.rank,
      ratingChange: entity.ratingChange,
      newRating: entity.newRating,
    );
  }

  /// Create ContestModel from JSON map
  factory ContestModel.fromJson(Map<String, dynamic> json) {
    return ContestModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      name: JsonSerializationHelper.safeGet<String>(json, 'name') ?? '',
      platform: JsonSerializationHelper.safeGet<String>(json, 'platform') ?? '',
      date: JsonSerializationHelper.safeGet<String>(json, 'date') ?? '',
      rank: JsonSerializationHelper.safeGet<int>(json, 'rank') ?? 0,
      ratingChange: JsonSerializationHelper.safeGet<int>(json, 'ratingChange') ?? 0,
      newRating: JsonSerializationHelper.safeGet<int>(json, 'newRating') ?? 0,
    );
  }

  /// Convert ContestModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'platform': platform,
      'date': date,
      'rank': rank,
      'ratingChange': ratingChange,
      'newRating': newRating,
    };
  }

  /// Convert to domain entity
  ContestEntity toEntity() {
    return ContestEntity(
      id: id,
      name: name,
      platform: platform,
      date: date,
      rank: rank,
      ratingChange: ratingChange,
      newRating: newRating,
    );
  }
}