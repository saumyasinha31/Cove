import '../entities/interview_question_entity.dart';
import '../repositories/interview_question_repository.dart';

class AddQuestionUseCase {
  final InterviewQuestionRepository repository;

  const AddQuestionUseCase(this.repository);

  Future<void> call(InterviewQuestionEntity question) async {
    await repository.addQuestion(question);
  }
}