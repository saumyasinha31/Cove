import '../../domain/entities/resource_entity.dart';
import '../../domain/repositories/resource_repository.dart';
import '../datasources/resource_local_datasource.dart';
import '../models/resource_model.dart';

class ResourceRepositoryImpl implements ResourceRepository {
  final ResourceLocalDataSource localDataSource;

  const ResourceRepositoryImpl(this.localDataSource);

  @override
  Future<void> saveResource(ResourceEntity resource) async {
    final resourceModel = ResourceModel.fromEntity(resource);
    await localDataSource.saveResource(resourceModel);
  }

  @override
  Future<List<ResourceEntity>> getAllResources() async {
    final resourceModels = await localDataSource.getAllResources();
    return resourceModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<ResourceEntity?> getResourceById(String id) async {
    final resourceModel = await localDataSource.getResourceById(id);
    return resourceModel?.toEntity();
  }

  @override
  Future<ResourceEntity?> getResourceByName(String name) async {
    final resourceModel = await localDataSource.getResourceByName(name);
    return resourceModel?.toEntity();
  }

  @override
  Future<void> updateResource(ResourceEntity resource) async {
    final resourceModel = ResourceModel.fromEntity(resource);
    await localDataSource.saveResource(resourceModel);
  }

  @override
  Future<void> deleteResource(String id) async {
    await localDataSource.deleteResource(id);
  }

  @override
  Future<List<ResourceEntity>> getResourcesByType(String type) async {
    final resourceModels = await localDataSource.getResourcesByType(type);
    return resourceModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ResourceEntity>> getLinkResources() async {
    final resourceModels = await localDataSource.getLinkResources();
    return resourceModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ResourceEntity>> getTemplateResources() async {
    final resourceModels = await localDataSource.getTemplateResources();
    return resourceModels.map((model) => model.toEntity()).toList();
  }
}