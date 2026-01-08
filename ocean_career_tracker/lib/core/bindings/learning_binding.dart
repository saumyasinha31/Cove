import 'package:get/get.dart';

/// Learning feature binding for dependency injection
/// This will be implemented when the Learning feature is created
class LearningBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: Implement learning dependencies when LearningController is created
    // Get.lazyPut<LearningController>(() => LearningController());
    // Get.lazyPut<LearningRepository>(() => LearningRepositoryImpl());
  }
}