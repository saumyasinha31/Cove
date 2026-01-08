import '../entities/interview_question_entity.dart';
import '../repositories/interview_question_repository.dart';

class SearchQuestionsUseCase {
  final InterviewQuestionRepository repository;

  const SearchQuestionsUseCase(this.repository);

  Future<List<InterviewQuestionEntity>> call(String query) async {
    if (query.trim().isEmpty) {
      return await repository.getAllQuestions();
    }
    return await repository.searchQuestions(query);
  }
}