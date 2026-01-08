import '../repositories/interview_question_repository.dart';

class DeleteQuestionUseCase {
  final InterviewQuestionRepository repository;

  const DeleteQuestionUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteQuestion(id);
  }
}