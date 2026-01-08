import '../repositories/learning_repository.dart';

class DeleteLearningTopicUseCase {
  final LearningRepository repository;

  const DeleteLearningTopicUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteTopic(id);
  }
}