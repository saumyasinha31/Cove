import '../../../../core/storage/storage_interface.dart';
import '../../../../core/storage/storage_keys.dart';
import '../models/interview_question_model.dart';

class InterviewQuestionLocalDataSource {
  final StorageInterface storage;

  const InterviewQuestionLocalDataSource(this.storage);

  // Basic CRUD operations
  Future<void> saveQuestion(InterviewQuestionModel question) async {
    final questions = await getAllQuestions();
    questions.removeWhere((q) => q.id == question.id);
    questions.add(question);
    
    final questionsJson = questions.map((q) => q.toJson()).toList();
    await storage.write(StorageKeys.interviewQuestions, questionsJson);
  }

  Future<List<InterviewQuestionModel>> getAllQuestions() async {
    final questionsJson = await storage.read<List<dynamic>>(StorageKeys.interviewQuestions);
    if (questionsJson == null) return [];
    
    return questionsJson
        .map((json) => InterviewQuestionModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<InterviewQuestionModel?> getQuestionById(String id) async {
    final questions = await getAllQuestions();
    try {
      return questions.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteQuestion(String id) async {
    final questions = await getAllQuestions();
    questions.removeWhere((q) => q.id == id);
    
    final questionsJson = questions.map((q) => q.toJson()).toList();
    await storage.write(StorageKeys.interviewQuestions, questionsJson);
  }

  // Category and difficulty filtering
  Future<List<InterviewQuestionModel>> getQuestionsByCategory(String category) async {
    final allQuestions = await getAllQuestions();
    return allQuestions.where((question) => question.category == category).toList();
  }

  Future<List<InterviewQuestionModel>> getQuestionsByDifficulty(String difficulty) async {
    final allQuestions = await getAllQuestions();
    return allQuestions.where((question) => question.difficulty == difficulty).toList();
  }

  Future<List<InterviewQuestionModel>> getQuestionsByCategoryAndDifficulty(
    String category,
    String difficulty,
  ) async {
    final allQuestions = await getAllQuestions();
    return allQuestions
        .where((question) => 
            question.category == category && question.difficulty == difficulty)
        .toList();
  }

  // Review status operations
  Future<List<InterviewQuestionModel>> getReviewedQuestions() async {
    final allQuestions = await getAllQuestions();
    return allQuestions.where((question) => question.reviewed).toList();
  }

  Future<List<InterviewQuestionModel>> getUnreviewedQuestions() async {
    final allQuestions = await getAllQuestions();
    return allQuestions.where((question) => !question.reviewed).toList();
  }

  Future<void> markQuestionAsReviewed(String id) async {
    final question = await getQuestionById(id);
    if (question != null) {
      final updatedQuestion = InterviewQuestionModel.fromEntity(
        question.copyWith(reviewed: true),
      );
      await saveQuestion(updatedQuestion);
    }
  }

  Future<void> markQuestionAsUnreviewed(String id) async {
    final question = await getQuestionById(id);
    if (question != null) {
      final updatedQuestion = InterviewQuestionModel.fromEntity(
        question.copyWith(reviewed: false),
      );
      await saveQuestion(updatedQuestion);
    }
  }

  // Search functionality
  Future<List<InterviewQuestionModel>> searchQuestions(String query) async {
    final allQuestions = await getAllQuestions();
    final lowercaseQuery = query.toLowerCase();
    
    return allQuestions.where((question) {
      return question.question.toLowerCase().contains(lowercaseQuery) ||
             question.category.toLowerCase().contains(lowercaseQuery) ||
             (question.answer?.toLowerCase().contains(lowercaseQuery) ?? false) ||
             (question.notes?.toLowerCase().contains(lowercaseQuery) ?? false);
    }).toList();
  }

  // Statistics
  Future<Map<String, int>> getQuestionCountByCategory() async {
    final questions = await getAllQuestions();
    final stats = <String, int>{};
    
    for (final question in questions) {
      stats[question.category] = (stats[question.category] ?? 0) + 1;
    }
    
    return stats;
  }

  Future<Map<String, int>> getQuestionCountByDifficulty() async {
    final questions = await getAllQuestions();
    final stats = <String, int>{};
    
    for (final question in questions) {
      stats[question.difficulty] = (stats[question.difficulty] ?? 0) + 1;
    }
    
    return stats;
  }

  Future<int> getTotalQuestionsCount() async {
    final questions = await getAllQuestions();
    return questions.length;
  }

  Future<int> getReviewedQuestionsCount() async {
    final reviewedQuestions = await getReviewedQuestions();
    return reviewedQuestions.length;
  }
}