import 'package:get/get.dart';
import '../storage/storage_interface.dart';
import '../storage/local_storage_impl.dart';

/// Dependency injection setup for the application
class DependencyInjection {
  /// Initialize all dependencies
  static Future<void> init() async {
    // Initialize storage
    final storage = LocalStorageImpl();
    await storage.init();
    
    // Register storage as a singleton
    Get.put<StorageInterface>(storage, permanent: true);
    
    // Other core services will be registered here in future tasks
    // Example:
    // Get.put<ApiService>(ApiService(), permanent: true);
    // Get.put<AuthService>(AuthService(), permanent: true);
  }
  
  /// Register feature-specific dependencies
  /// This will be called by individual feature bindings
  static void registerFeatureDependencies() {
    // Feature-specific dependencies will be registered here
    // This method will be expanded as features are implemented
  }
}