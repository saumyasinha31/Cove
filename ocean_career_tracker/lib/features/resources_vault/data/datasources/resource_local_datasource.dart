import '../../../../core/storage/storage_interface.dart';
import '../../../../core/storage/storage_keys.dart';
import '../models/resource_model.dart';

class ResourceLocalDataSource {
  final StorageInterface storage;

  const ResourceLocalDataSource(this.storage);

  // Resource CRUD operations
  Future<void> saveResource(ResourceModel resource) async {
    final resources = await getAllResources();
    resources.removeWhere((res) => res.id == resource.id);
    resources.add(resource);
    
    final resourcesJson = resources.map((res) => res.toJson()).toList();
    await storage.write(StorageKeys.resources, resourcesJson);
  }

  Future<List<ResourceModel>> getAllResources() async {
    final resourcesJson = await storage.read<List<dynamic>>(StorageKeys.resources);
    if (resourcesJson == null) return [];
    
    return resourcesJson
        .map((json) => ResourceModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<ResourceModel?> getResourceById(String id) async {
    final resources = await getAllResources();
    try {
      return resources.firstWhere((resource) => resource.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<ResourceModel?> getResourceByName(String name) async {
    final resources = await getAllResources();
    try {
      return resources.firstWhere((resource) => resource.name.toLowerCase() == name.toLowerCase());
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteResource(String id) async {
    final resources = await getAllResources();
    resources.removeWhere((res) => res.id == id);
    
    final resourcesJson = resources.map((res) => res.toJson()).toList();
    await storage.write(StorageKeys.resources, resourcesJson);
  }

  // Resource filtering
  Future<List<ResourceModel>> getResourcesByType(String type) async {
    final allResources = await getAllResources();
    return allResources.where((resource) => resource.type == type).toList();
  }

  Future<List<ResourceModel>> getLinkResources() async {
    return await getResourcesByType('link');
  }

  Future<List<ResourceModel>> getTemplateResources() async {
    return await getResourcesByType('template');
  }
}