import '../entities/development_activity_entity.dart';
import '../repositories/development_repository.dart';

class UpdateDevelopmentActivityUseCase {
  final DevelopmentRepository repository;

  const UpdateDevelopmentActivityUseCase(this.repository);

  Future<void> call(DevelopmentActivityEntity activity) async {
    await repository.updateActivity(activity);
  }
}