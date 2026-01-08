import '../entities/resource_entity.dart';

abstract class ResourceRepository {
  // Resource CRUD operations
  Future<void> saveResource(ResourceEntity resource);
  Future<List<ResourceEntity>> getAllResources();
  Future<ResourceEntity?> getResourceById(String id);
  Future<ResourceEntity?> getResourceByName(String name);
  Future<void> updateResource(ResourceEntity resource);
  Future<void> deleteResource(String id);

  // Resource filtering
  Future<List<ResourceEntity>> getResourcesByType(String type);
  Future<List<ResourceEntity>> getLinkResources();
  Future<List<ResourceEntity>> getTemplateResources();
}