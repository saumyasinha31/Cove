import '../entities/learning_topic_entity.dart';
import '../repositories/learning_repository.dart';

class GetAllTopicsUseCase {
  final LearningRepository repository;

  const GetAllTopicsUseCase(this.repository);

  Future<List<LearningTopicEntity>> call() async {
    return await repository.getAllTopics();
  }
}