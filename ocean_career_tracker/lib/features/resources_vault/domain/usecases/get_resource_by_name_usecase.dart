import '../entities/resource_entity.dart';
import '../repositories/resource_repository.dart';

class GetResourceByNameUseCase {
  final ResourceRepository repository;

  const GetResourceByNameUseCase(this.repository);

  Future<ResourceEntity?> call(String name) async {
    return await repository.getResourceByName(name);
  }
}