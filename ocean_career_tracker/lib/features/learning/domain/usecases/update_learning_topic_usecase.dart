import '../entities/learning_topic_entity.dart';
import '../repositories/learning_repository.dart';

class UpdateLearningTopicUseCase {
  final LearningRepository repository;

  const UpdateLearningTopicUseCase(this.repository);

  Future<void> call(LearningTopicEntity topic) async {
    await repository.updateTopic(topic);
  }
}