import '../entities/interview_question_entity.dart';
import '../repositories/interview_question_repository.dart';

class GetAllQuestionsUseCase {
  final InterviewQuestionRepository repository;

  const GetAllQuestionsUseCase(this.repository);

  Future<List<InterviewQuestionEntity>> call() async {
    return await repository.getAllQuestions();
  }
}