import '../entities/interview_question_entity.dart';
import '../repositories/interview_question_repository.dart';

class UpdateQuestionUseCase {
  final InterviewQuestionRepository repository;

  const UpdateQuestionUseCase(this.repository);

  Future<void> call(InterviewQuestionEntity question) async {
    await repository.updateQuestion(question);
  }
}