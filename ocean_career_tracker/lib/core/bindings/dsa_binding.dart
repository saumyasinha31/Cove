import 'package:get/get.dart';
import '../../features/dsa/presentation/controllers/dsa_controller.dart';
import '../../features/dsa/domain/usecases/add_problem_usecase.dart';
import '../../features/dsa/domain/usecases/add_contest_usecase.dart';
import '../../features/dsa/domain/usecases/get_rating_history_usecase.dart';
import '../../features/dsa/domain/usecases/get_problem_stats_usecase.dart';
import '../../features/dsa/data/repositories/dsa_repository_impl.dart';
import '../../features/dsa/data/datasources/dsa_local_datasource.dart';
import '../storage/storage_interface.dart';

/// DSA feature binding for dependency injection
class DSABinding extends Bindings {
  @override
  void dependencies() {
    // Data Source
    Get.lazyPut<DSALocalDataSource>(
      () => DSALocalDataSource(Get.find<StorageInterface>()),
    );

    // Repository
    Get.lazyPut<DSARepositoryImpl>(
      () => DSARepositoryImpl(Get.find<DSALocalDataSource>()),
    );

    // Use Cases
    Get.lazyPut<AddProblemUseCase>(
      () => AddProblemUseCase(Get.find<DSARepositoryImpl>()),
    );

    Get.lazyPut<AddContestUseCase>(
      () => AddContestUseCase(Get.find<DSARepositoryImpl>()),
    );

    Get.lazyPut<GetRatingHistoryUseCase>(
      () => GetRatingHistoryUseCase(Get.find<DSARepositoryImpl>()),
    );

    Get.lazyPut<GetProblemStatsUseCase>(
      () => GetProblemStatsUseCase(Get.find<DSARepositoryImpl>()),
    );

    // Controller
    Get.lazyPut<DSAController>(
      () => DSAController(
        addProblemUseCase: Get.find<AddProblemUseCase>(),
        addContestUseCase: Get.find<AddContestUseCase>(),
        getRatingHistoryUseCase: Get.find<GetRatingHistoryUseCase>(),
        getProblemStatsUseCase: Get.find<GetProblemStatsUseCase>(),
      ),
    );
  }
}