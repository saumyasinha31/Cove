import '../entities/resource_entity.dart';
import '../repositories/resource_repository.dart';

class GetLinkResourcesUseCase {
  final ResourceRepository repository;

  const GetLinkResourcesUseCase(this.repository);

  Future<List<ResourceEntity>> call() async {
    return await repository.getLinkResources();
  }
}