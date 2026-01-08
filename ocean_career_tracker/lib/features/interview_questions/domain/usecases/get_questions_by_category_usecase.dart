import '../entities/interview_question_entity.dart';
import '../repositories/interview_question_repository.dart';

class GetQuestionsByCategoryUseCase {
  final InterviewQuestionRepository repository;

  const GetQuestionsByCategoryUseCase(this.repository);

  Future<List<InterviewQuestionEntity>> call(String category) async {
    return await repository.getQuestionsByCategory(category);
  }
}