import '../entities/learning_topic_entity.dart';

abstract class LearningRepository {
  // Topic operations
  Future<void> addTopic(LearningTopicEntity topic);
  Future<List<LearningTopicEntity>> getAllTopics();
  Future<List<LearningTopicEntity>> getTopicsBySubject(String subject);
  Future<LearningTopicEntity?> getTopicById(String id);
  Future<void> updateTopic(LearningTopicEntity topic);
  Future<void> deleteTopic(String id);

  // Progress operations
  Future<Map<String, double>> getSubjectProgress();
  Future<double> getOverallProgress();
  Future<int> getCompletedTopicsCount();
  Future<int> getTotalTopicsCount();
  Future<List<String>> getAvailableSubjects();
}