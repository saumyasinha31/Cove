import '../entities/development_activity_entity.dart';
import '../repositories/development_repository.dart';

class GetAllDevelopmentActivitiesUseCase {
  final DevelopmentRepository repository;

  const GetAllDevelopmentActivitiesUseCase(this.repository);

  Future<List<DevelopmentActivityEntity>> call() async {
    return await repository.getAllActivities();
  }
}