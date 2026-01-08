import '../entities/interview_question_entity.dart';

abstract class InterviewQuestionRepository {
  // Basic CRUD operations
  Future<void> addQuestion(InterviewQuestionEntity question);
  Future<List<InterviewQuestionEntity>> getAllQuestions();
  Future<InterviewQuestionEntity?> getQuestionById(String id);
  Future<void> updateQuestion(InterviewQuestionEntity question);
  Future<void> deleteQuestion(String id);

  // Category and difficulty filtering
  Future<List<InterviewQuestionEntity>> getQuestionsByCategory(String category);
  Future<List<InterviewQuestionEntity>> getQuestionsByDifficulty(String difficulty);
  Future<List<InterviewQuestionEntity>> getQuestionsByCategoryAndDifficulty(
    String category,
    String difficulty,
  );

  // Review status operations
  Future<List<InterviewQuestionEntity>> getReviewedQuestions();
  Future<List<InterviewQuestionEntity>> getUnreviewedQuestions();
  Future<void> markQuestionAsReviewed(String id);
  Future<void> markQuestionAsUnreviewed(String id);

  // Search functionality
  Future<List<InterviewQuestionEntity>> searchQuestions(String query);

  // Statistics
  Future<Map<String, int>> getQuestionCountByCategory();
  Future<Map<String, int>> getQuestionCountByDifficulty();
  Future<int> getTotalQuestionsCount();
  Future<int> getReviewedQuestionsCount();
}