import 'package:get/get.dart';
import '../controllers/dsa_controller.dart';
import '../../domain/usecases/add_problem_usecase.dart';
import '../../domain/usecases/add_contest_usecase.dart';
import '../../domain/usecases/get_rating_history_usecase.dart';
import '../../domain/usecases/get_problem_stats_usecase.dart';
import '../../data/repositories/dsa_repository_impl.dart';
import '../../data/datasources/dsa_local_datasource.dart';
import '../../../../core/storage/storage_interface.dart';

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