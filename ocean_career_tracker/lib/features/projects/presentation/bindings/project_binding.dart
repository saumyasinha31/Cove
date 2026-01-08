import 'package:get/get.dart';
import '../controllers/project_controller.dart';
import '../../domain/usecases/create_project_usecase.dart';
import '../../domain/usecases/get_all_projects_usecase.dart';
import '../../domain/usecases/get_project_by_id_usecase.dart';
import '../../domain/usecases/update_project_usecase.dart';
import '../../domain/usecases/delete_project_usecase.dart';
import '../../domain/usecases/get_projects_by_status_usecase.dart';
import '../../domain/usecases/get_project_stats_usecase.dart';
import '../../data/repositories/project_repository_impl.dart';
import '../../data/datasources/project_local_datasource.dart';
import '../../../../core/storage/storage_interface.dart';

class ProjectBinding extends Bindings {
  @override
  void dependencies() {
    // Data Source
    Get.lazyPut<ProjectLocalDataSource>(
      () => ProjectLocalDataSource(Get.find<StorageInterface>()),
    );

    // Repository
    Get.lazyPut<ProjectRepositoryImpl>(
      () => ProjectRepositoryImpl(Get.find<ProjectLocalDataSource>()),
    );

    // Use Cases
    Get.lazyPut<CreateProjectUseCase>(
      () => CreateProjectUseCase(Get.find<ProjectRepositoryImpl>()),
    );

    Get.lazyPut<GetAllProjectsUseCase>(
      () => GetAllProjectsUseCase(Get.find<ProjectRepositoryImpl>()),
    );

    Get.lazyPut<GetProjectByIdUseCase>(
      () => GetProjectByIdUseCase(Get.find<ProjectRepositoryImpl>()),
    );

    Get.lazyPut<UpdateProjectUseCase>(
      () => UpdateProjectUseCase(Get.find<ProjectRepositoryImpl>()),
    );

    Get.lazyPut<DeleteProjectUseCase>(
      () => DeleteProjectUseCase(Get.find<ProjectRepositoryImpl>()),
    );

    Get.lazyPut<GetProjectsByStatusUseCase>(
      () => GetProjectsByStatusUseCase(Get.find<ProjectRepositoryImpl>()),
    );

    Get.lazyPut<GetProjectStatsUseCase>(
      () => GetProjectStatsUseCase(Get.find<ProjectRepositoryImpl>()),
    );

    // Controller
    Get.lazyPut<ProjectController>(
      () => ProjectController(
        createProjectUseCase: Get.find<CreateProjectUseCase>(),
        getAllProjectsUseCase: Get.find<GetAllProjectsUseCase>(),
        getProjectByIdUseCase: Get.find<GetProjectByIdUseCase>(),
        updateProjectUseCase: Get.find<UpdateProjectUseCase>(),
        deleteProjectUseCase: Get.find<DeleteProjectUseCase>(),
        getProjectsByStatusUseCase: Get.find<GetProjectsByStatusUseCase>(),
        getProjectStatsUseCase: Get.find<GetProjectStatsUseCase>(),
      ),
    );
  }
}