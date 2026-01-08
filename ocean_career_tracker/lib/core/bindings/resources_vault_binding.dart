import 'package:get/get.dart';
import '../../features/resources_vault/presentation/bindings/resources_binding.dart';

/// Resources Vault feature binding for dependency injection
class ResourcesVaultBinding extends Bindings {
  @override
  void dependencies() {
    // Delegate to the actual ResourcesBinding
    ResourcesBinding().dependencies();
  }
}