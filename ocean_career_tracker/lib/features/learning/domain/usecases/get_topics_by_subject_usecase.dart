import '../entities/learning_topic_entity.dart';
import '../repositories/learning_repository.dart';

class GetTopicsBySubjectUseCase {
  final LearningRepository repository;

  const GetTopicsBySubjectUseCase(this.repository);

  Future<List<LearningTopicEntity>> call(String subject) async {
    return await repository.getTopicsBySubject(subject);
  }
}