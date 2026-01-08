import '../entities/development_activity_entity.dart';
import '../repositories/development_repository.dart';

class GetDevelopmentActivityByIdUseCase {
  final DevelopmentRepository repository;

  const GetDevelopmentActivityByIdUseCase(this.repository);

  Future<DevelopmentActivityEntity?> call(String id) async {
    return await repository.getActivityById(id);
  }
}