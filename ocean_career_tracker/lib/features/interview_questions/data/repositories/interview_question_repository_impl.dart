import '../../domain/entities/interview_question_entity.dart';
import '../../domain/repositories/interview_question_repository.dart';
import '../datasources/interview_question_local_datasource.dart';
import '../models/interview_question_model.dart';

class InterviewQuestionRepositoryImpl implements InterviewQuestionRepository {
  final InterviewQuestionLocalDataSource localDataSource;

  const InterviewQuestionRepositoryImpl(this.localDataSource);

  @override
  Future<void> addQuestion(InterviewQuestionEntity question) async {
    final questionModel = InterviewQuestionModel.fromEntity(question);
    await localDataSource.saveQuestion(questionModel);
  }

  @override
  Future<List<InterviewQuestionEntity>> getAllQuestions() async {
    final questionModels = await localDataSource.getAllQuestions();
    return questionModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<InterviewQuestionEntity?> getQuestionById(String id) async {
    final questionModel = await localDataSource.getQuestionById(id);
    return questionModel?.toEntity();
  }

  @override
  Future<void> updateQuestion(InterviewQuestionEntity question) async {
    final questionModel = InterviewQuestionModel.fromEntity(question);
    await localDataSource.saveQuestion(questionModel);
  }

  @override
  Future<void> deleteQuestion(String id) async {
    await localDataSource.deleteQuestion(id);
  }

  @override
  Future<List<InterviewQuestionEntity>> getQuestionsByCategory(String category) async {
    final questionModels = await localDataSource.getQuestionsByCategory(category);
    return questionModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<InterviewQuestionEntity>> getQuestionsByDifficulty(String difficulty) async {
    final questionModels = await localDataSource.getQuestionsByDifficulty(difficulty);
    return questionModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<InterviewQuestionEntity>> getQuestionsByCategoryAndDifficulty(
    String category,
    String difficulty,
  ) async {
    final questionModels = await localDataSource.getQuestionsByCategoryAndDifficulty(
      category,
      difficulty,
    );
    return questionModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<InterviewQuestionEntity>> getReviewedQuestions() async {
    final questionModels = await localDataSource.getReviewedQuestions();
    return questionModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<InterviewQuestionEntity>> getUnreviewedQuestions() async {
    final questionModels = await localDataSource.getUnreviewedQuestions();
    return questionModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> markQuestionAsReviewed(String id) async {
    await localDataSource.markQuestionAsReviewed(id);
  }

  @override
  Future<void> markQuestionAsUnreviewed(String id) async {
    await localDataSource.markQuestionAsUnreviewed(id);
  }

  @override
  Future<List<InterviewQuestionEntity>> searchQuestions(String query) async {
    final questionModels = await localDataSource.searchQuestions(query);
    return questionModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Map<String, int>> getQuestionCountByCategory() async {
    return await localDataSource.getQuestionCountByCategory();
  }

  @override
  Future<Map<String, int>> getQuestionCountByDifficulty() async {
    return await localDataSource.getQuestionCountByDifficulty();
  }

  @override
  Future<int> getTotalQuestionsCount() async {
    return await localDataSource.getTotalQuestionsCount();
  }

  @override
  Future<int> getReviewedQuestionsCount() async {
    return await localDataSource.getReviewedQuestionsCount();
  }
}