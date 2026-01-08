import '../../domain/entities/learning_topic_entity.dart';
import '../../domain/repositories/learning_repository.dart';
import '../datasources/learning_local_datasource.dart';
import '../models/learning_topic_model.dart';

class LearningRepositoryImpl implements LearningRepository {
  final LearningLocalDataSource localDataSource;

  const LearningRepositoryImpl(this.localDataSource);

  @override
  Future<void> addTopic(LearningTopicEntity topic) async {
    final topicModel = LearningTopicModel.fromEntity(topic);
    await localDataSource.saveTopic(topicModel);
  }

  @override
  Future<List<LearningTopicEntity>> getAllTopics() async {
    final topicModels = await localDataSource.getAllTopics();
    return topicModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<LearningTopicEntity>> getTopicsBySubject(String subject) async {
    final topicModels = await localDataSource.getTopicsBySubject(subject);
    return topicModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<LearningTopicEntity?> getTopicById(String id) async {
    final topicModel = await localDataSource.getTopicById(id);
    return topicModel?.toEntity();
  }

  @override
  Future<void> updateTopic(LearningTopicEntity topic) async {
    final topicModel = LearningTopicModel.fromEntity(topic);
    await localDataSource.saveTopic(topicModel);
  }

  @override
  Future<void> deleteTopic(String id) async {
    await localDataSource.deleteTopic(id);
  }

  @override
  Future<Map<String, double>> getSubjectProgress() async {
    return await localDataSource.getSubjectProgress();
  }

  @override
  Future<double> getOverallProgress() async {
    return await localDataSource.getOverallProgress();
  }

  @override
  Future<int> getCompletedTopicsCount() async {
    return await localDataSource.getCompletedTopicsCount();
  }

  @override
  Future<int> getTotalTopicsCount() async {
    return await localDataSource.getTotalTopicsCount();
  }

  @override
  Future<List<String>> getAvailableSubjects() async {
    return await localDataSource.getAvailableSubjects();
  }
}