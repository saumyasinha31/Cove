import 'package:get/get.dart';
import '../controllers/job_application_controller.dart';
import '../../domain/usecases/create_job_application_usecase.dart';
import '../../domain/usecases/get_all_job_applications_usecase.dart';
import '../../domain/usecases/get_job_application_by_id_usecase.dart';
import '../../domain/usecases/update_job_application_usecase.dart';
import '../../domain/usecases/delete_job_application_usecase.dart';
import '../../domain/usecases/get_job_applications_by_status_usecase.dart';
import '../../domain/usecases/get_job_application_stats_usecase.dart';
import '../../data/repositories/job_application_repository_impl.dart';
import '../../data/datasources/job_application_local_datasource.dart';
import '../../../../core/storage/storage_interface.dart';

class JobApplicationBinding extends Bindings {
  @override
  void dependencies() {
    // Data Source
    Get.lazyPut<JobApplicationLocalDataSource>(
      () => JobApplicationLocalDataSource(Get.find<StorageInterface>()),
    );

    // Repository
    Get.lazyPut<JobApplicationRepositoryImpl>(
      () => JobApplicationRepositoryImpl(Get.find<JobApplicationLocalDataSource>()),
    );

    // Use Cases
    Get.lazyPut<CreateJobApplicationUseCase>(
      () => CreateJobApplicationUseCase(Get.find<JobApplicationRepositoryImpl>()),
    );

    Get.lazyPut<GetAllJobApplicationsUseCase>(
      () => GetAllJobApplicationsUseCase(Get.find<JobApplicationRepositoryImpl>()),
    );

    Get.lazyPut<GetJobApplicationByIdUseCase>(
      () => GetJobApplicationByIdUseCase(Get.find<JobApplicationRepositoryImpl>()),
    );

    Get.lazyPut<UpdateJobApplicationUseCase>(
      () => UpdateJobApplicationUseCase(Get.find<JobApplicationRepositoryImpl>()),
    );

    Get.lazyPut<DeleteJobApplicationUseCase>(
      () => DeleteJobApplicationUseCase(Get.find<JobApplicationRepositoryImpl>()),
    );

    Get.lazyPut<GetJobApplicationsByStatusUseCase>(
      () => GetJobApplicationsByStatusUseCase(Get.find<JobApplicationRepositoryImpl>()),
    );

    Get.lazyPut<GetJobApplicationStatsUseCase>(
      () => GetJobApplicationStatsUseCase(Get.find<JobApplicationRepositoryImpl>()),
    );

    // Controller
    Get.lazyPut<JobApplicationController>(
      () => JobApplicationController(
        createJobApplicationUseCase: Get.find<CreateJobApplicationUseCase>(),
        getAllJobApplicationsUseCase: Get.find<GetAllJobApplicationsUseCase>(),
        getJobApplicationByIdUseCase: Get.find<GetJobApplicationByIdUseCase>(),
        updateJobApplicationUseCase: Get.find<UpdateJobApplicationUseCase>(),
        deleteJobApplicationUseCase: Get.find<DeleteJobApplicationUseCase>(),
        getJobApplicationsByStatusUseCase: Get.find<GetJobApplicationsByStatusUseCase>(),
        getJobApplicationStatsUseCase: Get.find<GetJobApplicationStatsUseCase>(),
      ),
    );
  }
}