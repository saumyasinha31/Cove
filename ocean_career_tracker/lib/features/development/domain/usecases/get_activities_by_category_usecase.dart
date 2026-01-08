import '../entities/development_activity_entity.dart';
import '../repositories/development_repository.dart';

class GetActivitiesByCategoryUseCase {
  final DevelopmentRepository repository;

  const GetActivitiesByCategoryUseCase(this.repository);

  Future<List<DevelopmentActivityEntity>> call(String category) async {
    return await repository.getActivitiesByCategory(category);
  }
}