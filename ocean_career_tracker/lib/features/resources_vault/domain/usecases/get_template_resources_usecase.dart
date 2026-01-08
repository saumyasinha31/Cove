import '../entities/resource_entity.dart';
import '../repositories/resource_repository.dart';

class GetTemplateResourcesUseCase {
  final ResourceRepository repository;

  const GetTemplateResourcesUseCase(this.repository);

  Future<List<ResourceEntity>> call() async {
    return await repository.getTemplateResources();
  }
}