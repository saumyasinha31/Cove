import '../entities/development_activity_entity.dart';
import '../repositories/development_repository.dart';

class CreateDevelopmentActivityUseCase {
  final DevelopmentRepository repository;

  const CreateDevelopmentActivityUseCase(this.repository);

  Future<void> call(DevelopmentActivityEntity activity) async {
    await repository.createActivity(activity);
  }
}