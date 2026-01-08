import 'package:get/get.dart';
import '../controllers/interview_question_controller.dart';
import '../../domain/usecases/add_question_usecase.dart';
import '../../domain/usecases/get_all_questions_usecase.dart';
import '../../domain/usecases/update_question_usecase.dart';
import '../../domain/usecases/delete_question_usecase.dart';
import '../../domain/usecases/search_questions_usecase.dart';
import '../../domain/usecases/get_questions_by_category_usecase.dart';
import '../../domain/usecases/mark_question_reviewed_usecase.dart';
import '../../data/repositories/interview_question_repository_impl.dart';
import '../../data/datasources/interview_question_local_datasource.dart';
import '../../../../core/storage/storage_interface.dart';

class InterviewQuestionBinding extends Bindings {
  @override
  void dependencies() {
    // Data Source
    Get.lazyPut<InterviewQuestionLocalDataSource>(
      () => InterviewQuestionLocalDataSource(Get.find<StorageInterface>()),
    );

    // Repository
    Get.lazyPut<InterviewQuestionRepositoryImpl>(
      () => InterviewQuestionRepositoryImpl(Get.find<InterviewQuestionLocalDataSource>()),
    );

    // Use Cases
    Get.lazyPut<AddQuestionUseCase>(
      () => AddQuestionUseCase(Get.find<InterviewQuestionRepositoryImpl>()),
    );

    Get.lazyPut<GetAllQuestionsUseCase>(
      () => GetAllQuestionsUseCase(Get.find<InterviewQuestionRepositoryImpl>()),
    );

    Get.lazyPut<UpdateQuestionUseCase>(
      () => UpdateQuestionUseCase(Get.find<InterviewQuestionRepositoryImpl>()),
    );

    Get.lazyPut<DeleteQuestionUseCase>(
      () => DeleteQuestionUseCase(Get.find<InterviewQuestionRepositoryImpl>()),
    );

    Get.lazyPut<SearchQuestionsUseCase>(
      () => SearchQuestionsUseCase(Get.find<InterviewQuestionRepositoryImpl>()),
    );

    Get.lazyPut<GetQuestionsByCategoryUseCase>(
      () => GetQuestionsByCategoryUseCase(Get.find<InterviewQuestionRepositoryImpl>()),
    );

    Get.lazyPut<MarkQuestionReviewedUseCase>(
      () => MarkQuestionReviewedUseCase(Get.find<InterviewQuestionRepositoryImpl>()),
    );

    // Controller
    Get.lazyPut<InterviewQuestionController>(
      () => InterviewQuestionController(
        addQuestionUseCase: Get.find<AddQuestionUseCase>(),
        getAllQuestionsUseCase: Get.find<GetAllQuestionsUseCase>(),
        updateQuestionUseCase: Get.find<UpdateQuestionUseCase>(),
        deleteQuestionUseCase: Get.find<DeleteQuestionUseCase>(),
        searchQuestionsUseCase: Get.find<SearchQuestionsUseCase>(),
        getQuestionsByCategoryUseCase: Get.find<GetQuestionsByCategoryUseCase>(),
        markQuestionReviewedUseCase: Get.find<MarkQuestionReviewedUseCase>(),
      ),
    );
  }
}