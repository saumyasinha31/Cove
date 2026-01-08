import '../entities/rating_history_entity.dart';
import '../repositories/dsa_repository.dart';

class GetRatingHistoryUseCase {
  final DSARepository repository;

  const GetRatingHistoryUseCase(this.repository);

  Future<RatingHistoryEntity?> call(String platform) async {
    return await repository.getRatingHistory(platform);
  }
}