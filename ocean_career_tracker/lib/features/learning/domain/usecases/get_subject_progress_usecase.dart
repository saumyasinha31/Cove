import '../repositories/learning_repository.dart';

class GetSubjectProgressUseCase {
  final LearningRepository repository;

  const GetSubjectProgressUseCase(this.repository);

  Future<Map<String, double>> call() async {
    return await repository.getSubjectProgress();
  }
}