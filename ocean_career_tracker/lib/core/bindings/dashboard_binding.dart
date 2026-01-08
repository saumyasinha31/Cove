import 'package:get/get.dart';
import '../../features/dashboard/domain/repositories/dashboard_repository.dart';
import '../../features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';
import '../../features/dashboard/domain/usecases/update_progress_usecase.dart';
import '../../features/dashboard/data/datasources/dashboard_local_datasource.dart';
import '../../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../../features/dashboard/presentation/controllers/dashboard_controller.dart';
import '../storage/storage_interface.dart';

/// Dashboard feature binding for dependency injection
class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    // Data layer
    Get.lazyPut<DashboardLocalDataSource>(
      () => DashboardLocalDataSource(Get.find<StorageInterface>()),
    );
    
    Get.lazyPut<DashboardRepository>(
      () => DashboardRepositoryImpl(Get.find<DashboardLocalDataSource>()),
    );
    
    // Domain layer
    Get.lazyPut<GetDashboardDataUseCase>(
      () => GetDashboardDataUseCase(Get.find<DashboardRepository>()),
    );
    
    Get.lazyPut<UpdateProgressUseCase>(
      () => UpdateProgressUseCase(Get.find<DashboardRepository>()),
    );
    
    // Presentation layer
    Get.lazyPut<DashboardController>(
      () => DashboardController(
        getDashboardDataUseCase: Get.find<GetDashboardDataUseCase>(),
        updateProgressUseCase: Get.find<UpdateProgressUseCase>(),
      ),
    );
  }
}