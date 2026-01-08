import '../entities/resource_entity.dart';
import '../repositories/resource_repository.dart';

class GetAllResourcesUseCase {
  final ResourceRepository repository;

  const GetAllResourcesUseCase(this.repository);

  Future<List<ResourceEntity>> call() async {
    return await repository.getAllResources();
  }
}