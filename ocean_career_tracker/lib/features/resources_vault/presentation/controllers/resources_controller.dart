import 'package:get/get.dart';
import '../../domain/entities/resource_entity.dart';
import '../../domain/usecases/save_resource_usecase.dart';
import '../../domain/usecases/get_all_resources_usecase.dart';
import '../../domain/usecases/get_resource_by_name_usecase.dart';
import '../../domain/usecases/update_resource_usecase.dart';
import '../../domain/usecases/delete_resource_usecase.dart';
import '../../domain/usecases/copy_to_clipboard_usecase.dart';
import '../../domain/usecases/get_link_resources_usecase.dart';
import '../../domain/usecases/get_template_resources_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class ResourcesController extends GetxController {
  final SaveResourceUseCase saveResourceUseCase;
  final GetAllResourcesUseCase getAllResourcesUseCase;
  final GetResourceByNameUseCase getResourceByNameUseCase;
  final UpdateResourceUseCase updateResourceUseCase;
  final DeleteResourceUseCase deleteResourceUseCase;
  final CopyToClipboardUseCase copyToClipboardUseCase;
  final GetLinkResourcesUseCase getLinkResourcesUseCase;
  final GetTemplateResourcesUseCase getTemplateResourcesUseCase;

  ResourcesController({
    required this.saveResourceUseCase,
    required this.getAllResourcesUseCase,
    required this.getResourceByNameUseCase,
    required this.updateResourceUseCase,
    required this.deleteResourceUseCase,
    required this.copyToClipboardUseCase,
    required this.getLinkResourcesUseCase,
    required this.getTemplateResourcesUseCase,
  });

  // Observable state
  final _resources = <ResourceEntity>[].obs;
  final _linkResources = <ResourceEntity>[].obs;
  final _templateResources = <ResourceEntity>[].obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Form state
  final _selectedResourceType = 'link'.obs;

  // Getters
  List<ResourceEntity> get resources => _resources;
  List<ResourceEntity> get linkResources => _linkResources;
  List<ResourceEntity> get templateResources => _templateResources;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
  String get selectedResourceType => _selectedResourceType.value;

  // Resource type options
  final List<String> resourceTypeOptions = ['link', 'template'];

  // Predefined link resource names
  final List<String> linkResourceNames = [
    'Resume',
    'LinkedIn Profile',
    'Portfolio',
    'GitHub Profile',
  ];

  // Predefined template resource names
  final List<String> templateResourceNames = [
    'Cover Letter Template',
    'Follow-up Email Template',
    'Thank You Email Template',
    'Connection Request Template',
  ];

  @override
  void onInit() {
    super.onInit();
    loadResources();
  }

  /// Load all resources
  Future<void> loadResources() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final resourcesList = await getAllResourcesUseCase();
      _resources.value = resourcesList;

      // Load resources by type
      final linksList = await getLinkResourcesUseCase();
      _linkResources.value = linksList;

      final templatesList = await getTemplateResourcesUseCase();
      _templateResources.value = templatesList;
    } catch (e) {
      _error.value = 'Failed to load resources: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Save or update a resource
  Future<void> saveResource({
    required String name,
    required String type,
    required String content,
    String? id,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final resource = ResourceEntity(
        id: id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        type: type,
        name: name,
        content: content,
        lastUpdated: app_date_utils.DateUtils.formatDateISO(DateTime.now()),
      );

      if (id != null) {
        // Update existing resource
        await updateResourceUseCase(resource);
        
        // Update local lists
        final index = _resources.indexWhere((res) => res.id == id);
        if (index != -1) {
          _resources[index] = resource;
        }
        
        if (type == 'link') {
          final linkIndex = _linkResources.indexWhere((res) => res.id == id);
          if (linkIndex != -1) {
            _linkResources[linkIndex] = resource;
          }
        } else {
          final templateIndex = _templateResources.indexWhere((res) => res.id == id);
          if (templateIndex != -1) {
            _templateResources[templateIndex] = resource;
          }
        }
      } else {
        // Save new resource
        await saveResourceUseCase(resource);
        _resources.add(resource);
        
        if (type == 'link') {
          _linkResources.add(resource);
        } else {
          _templateResources.add(resource);
        }
      }

      Get.snackbar(
        'Success',
        'Resource saved successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to save resource: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to save resource',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Update resource content
  Future<void> updateResourceContent(String name, String content) async {
    try {
      final existingResource = await getResourceByNameUseCase(name);
      
      if (existingResource != null) {
        await saveResource(
          id: existingResource.id,
          name: name,
          type: existingResource.type,
          content: content,
        );
      } else {
        // Create new resource if it doesn't exist
        final type = linkResourceNames.contains(name) ? 'link' : 'template';
        await saveResource(
          name: name,
          type: type,
          content: content,
        );
      }
    } catch (e) {
      _error.value = 'Failed to update resource: ${e.toString()}';
    }
  }

  /// Get resource by name
  Future<ResourceEntity?> getResourceByName(String name) async {
    try {
      return await getResourceByNameUseCase(name);
    } catch (e) {
      _error.value = 'Failed to get resource: ${e.toString()}';
      return null;
    }
  }

  /// Delete a resource
  Future<void> deleteResource(String id) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await deleteResourceUseCase(id);
      
      // Remove from local lists
      _resources.removeWhere((resource) => resource.id == id);
      _linkResources.removeWhere((resource) => resource.id == id);
      _templateResources.removeWhere((resource) => resource.id == id);

      Get.snackbar(
        'Success',
        'Resource deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to delete resource: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to delete resource',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Copy resource content to clipboard
  Future<void> copyToClipboard(String content, {String? resourceName}) async {
    try {
      final successMessage = resourceName != null 
          ? '$resourceName copied to clipboard!'
          : 'Content copied to clipboard!';
      
      await copyToClipboardUseCase(content, successMessage: successMessage);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to copy to clipboard',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Set selected resource type
  void setSelectedResourceType(String type) {
    _selectedResourceType.value = type;
  }

  /// Get resource content by name (returns empty string if not found)
  Future<String> getResourceContent(String name) async {
    try {
      final resource = await getResourceByNameUseCase(name);
      return resource?.content ?? '';
    } catch (e) {
      return '';
    }
  }

  /// Check if resource exists
  Future<bool> resourceExists(String name) async {
    try {
      final resource = await getResourceByNameUseCase(name);
      return resource != null;
    } catch (e) {
      return false;
    }
  }

  /// Initialize default resources if they don't exist
  Future<void> initializeDefaultResources() async {
    try {
      // Initialize default link resources
      for (final name in linkResourceNames) {
        final exists = await resourceExists(name);
        if (!exists) {
          await saveResource(
            name: name,
            type: 'link',
            content: '',
          );
        }
      }

      // Initialize default template resources
      for (final name in templateResourceNames) {
        final exists = await resourceExists(name);
        if (!exists) {
          await saveResource(
            name: name,
            type: 'template',
            content: '',
          );
        }
      }

      // Reload resources after initialization
      await loadResources();
    } catch (e) {
      _error.value = 'Failed to initialize default resources: ${e.toString()}';
    }
  }

  /// Refresh resources data
  @override
  Future<void> refresh() async {
    await loadResources();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }
}