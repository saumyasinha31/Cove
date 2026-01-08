import 'package:get/get.dart';
import '../controllers/resources_controller.dart';
import '../../domain/usecases/save_resource_usecase.dart';
import '../../domain/usecases/get_all_resources_usecase.dart';
import '../../domain/usecases/get_resource_by_name_usecase.dart';
import '../../domain/usecases/update_resource_usecase.dart';
import '../../domain/usecases/delete_resource_usecase.dart';
import '../../domain/usecases/copy_to_clipboard_usecase.dart';
import '../../domain/usecases/get_link_resources_usecase.dart';
import '../../domain/usecases/get_template_resources_usecase.dart';
import '../../data/repositories/resource_repository_impl.dart';
import '../../data/datasources/resource_local_datasource.dart';
import '../../../../core/storage/storage_interface.dart';

class ResourcesBinding extends Bindings {
  @override
  void dependencies() {
    // Data Source
    Get.lazyPut<ResourceLocalDataSource>(
      () => ResourceLocalDataSource(Get.find<StorageInterface>()),
    );

    // Repository
    Get.lazyPut<ResourceRepositoryImpl>(
      () => ResourceRepositoryImpl(Get.find<ResourceLocalDataSource>()),
    );

    // Use Cases
    Get.lazyPut<SaveResourceUseCase>(
      () => SaveResourceUseCase(Get.find<ResourceRepositoryImpl>()),
    );

    Get.lazyPut<GetAllResourcesUseCase>(
      () => GetAllResourcesUseCase(Get.find<ResourceRepositoryImpl>()),
    );

    Get.lazyPut<GetResourceByNameUseCase>(
      () => GetResourceByNameUseCase(Get.find<ResourceRepositoryImpl>()),
    );

    Get.lazyPut<UpdateResourceUseCase>(
      () => UpdateResourceUseCase(Get.find<ResourceRepositoryImpl>()),
    );

    Get.lazyPut<DeleteResourceUseCase>(
      () => DeleteResourceUseCase(Get.find<ResourceRepositoryImpl>()),
    );

    Get.lazyPut<CopyToClipboardUseCase>(
      () => const CopyToClipboardUseCase(),
    );

    Get.lazyPut<GetLinkResourcesUseCase>(
      () => GetLinkResourcesUseCase(Get.find<ResourceRepositoryImpl>()),
    );

    Get.lazyPut<GetTemplateResourcesUseCase>(
      () => GetTemplateResourcesUseCase(Get.find<ResourceRepositoryImpl>()),
    );

    // Controller
    Get.lazyPut<ResourcesController>(
      () => ResourcesController(
        saveResourceUseCase: Get.find<SaveResourceUseCase>(),
        getAllResourcesUseCase: Get.find<GetAllResourcesUseCase>(),
        getResourceByNameUseCase: Get.find<GetResourceByNameUseCase>(),
        updateResourceUseCase: Get.find<UpdateResourceUseCase>(),
        deleteResourceUseCase: Get.find<DeleteResourceUseCase>(),
        copyToClipboardUseCase: Get.find<CopyToClipboardUseCase>(),
        getLinkResourcesUseCase: Get.find<GetLinkResourcesUseCase>(),
        getTemplateResourcesUseCase: Get.find<GetTemplateResourcesUseCase>(),
      ),
    );
  }
}