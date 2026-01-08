import '../entities/learning_topic_entity.dart';
import '../repositories/learning_repository.dart';

class AddLearningTopicUseCase {
  final LearningRepository repository;

  const AddLearningTopicUseCase(this.repository);

  Future<void> call(LearningTopicEntity topic) async {
    await repository.addTopic(topic);
  }
}