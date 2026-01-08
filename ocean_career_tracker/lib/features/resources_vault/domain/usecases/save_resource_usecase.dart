import '../entities/resource_entity.dart';
import '../repositories/resource_repository.dart';

class SaveResourceUseCase {
  final ResourceRepository repository;

  const SaveResourceUseCase(this.repository);

  Future<void> call(ResourceEntity resource) async {
    await repository.saveResource(resource);
  }
}