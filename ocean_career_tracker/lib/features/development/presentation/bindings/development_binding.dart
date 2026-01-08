import 'package:get/get.dart';
import '../controllers/development_controller.dart';
import '../../domain/usecases/create_development_activity_usecase.dart';
import '../../domain/usecases/get_all_development_activities_usecase.dart';
import '../../domain/usecases/get_activities_by_category_usecase.dart';
import '../../domain/usecases/update_development_activity_usecase.dart';
import '../../domain/usecases/delete_development_activity_usecase.dart';
import '../../domain/usecases/get_development_progress_usecase.dart';
import '../../domain/usecases/get_development_stats_usecase.dart';
import '../../data/repositories/development_repository_impl.dart';
import '../../data/datasources/development_local_datasource.dart';
import '../../../../core/storage/storage_interface.dart';

class DevelopmentBinding extends Bindings {
  @override
  void dependencies() {
    // Data Source
    Get.lazyPut<DevelopmentLocalDataSource>(
      () => DevelopmentLocalDataSource(Get.find<StorageInterface>()),
    );

    // Repository
    Get.lazyPut<DevelopmentRepositoryImpl>(
      () => DevelopmentRepositoryImpl(Get.find<DevelopmentLocalDataSource>()),
    );

    // Use Cases
    Get.lazyPut<CreateDevelopmentActivityUseCase>(
      () => CreateDevelopmentActivityUseCase(Get.find<DevelopmentRepositoryImpl>()),
    );

    Get.lazyPut<GetAllDevelopmentActivitiesUseCase>(
      () => GetAllDevelopmentActivitiesUseCase(Get.find<DevelopmentRepositoryImpl>()),
    );

    Get.lazyPut<GetActivitiesByCategoryUseCase>(
      () => GetActivitiesByCategoryUseCase(Get.find<DevelopmentRepositoryImpl>()),
    );

    Get.lazyPut<UpdateDevelopmentActivityUseCase>(
      () => UpdateDevelopmentActivityUseCase(Get.find<DevelopmentRepositoryImpl>()),
    );

    Get.lazyPut<DeleteDevelopmentActivityUseCase>(
      () => DeleteDevelopmentActivityUseCase(Get.find<DevelopmentRepositoryImpl>()),
    );

    Get.lazyPut<GetDevelopmentProgressUseCase>(
      () => GetDevelopmentProgressUseCase(Get.find<DevelopmentRepositoryImpl>()),
    );

    Get.lazyPut<GetDevelopmentStatsUseCase>(
      () => GetDevelopmentStatsUseCase(Get.find<DevelopmentRepositoryImpl>()),
    );

    // Controller
    Get.lazyPut<DevelopmentController>(
      () => DevelopmentController(
        createActivityUseCase: Get.find<CreateDevelopmentActivityUseCase>(),
        getAllActivitiesUseCase: Get.find<GetAllDevelopmentActivitiesUseCase>(),
        getActivitiesByCategoryUseCase: Get.find<GetActivitiesByCategoryUseCase>(),
        updateActivityUseCase: Get.find<UpdateDevelopmentActivityUseCase>(),
        deleteActivityUseCase: Get.find<DeleteDevelopmentActivityUseCase>(),
        getProgressUseCase: Get.find<GetDevelopmentProgressUseCase>(),
        getStatsUseCase: Get.find<GetDevelopmentStatsUseCase>(),
      ),
    );
  }
}