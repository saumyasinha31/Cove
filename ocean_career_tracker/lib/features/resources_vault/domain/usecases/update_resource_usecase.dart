import '../entities/resource_entity.dart';
import '../repositories/resource_repository.dart';

class UpdateResourceUseCase {
  final ResourceRepository repository;

  const UpdateResourceUseCase(this.repository);

  Future<void> call(ResourceEntity resource) async {
    await repository.updateResource(resource);
  }
}