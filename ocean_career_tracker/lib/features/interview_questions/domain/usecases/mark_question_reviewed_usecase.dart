import '../repositories/interview_question_repository.dart';

class MarkQuestionReviewedUseCase {
  final InterviewQuestionRepository repository;

  const MarkQuestionReviewedUseCase(this.repository);

  Future<void> call(String id, bool reviewed) async {
    if (reviewed) {
      await repository.markQuestionAsReviewed(id);
    } else {
      await repository.markQuestionAsUnreviewed(id);
    }
  }
}