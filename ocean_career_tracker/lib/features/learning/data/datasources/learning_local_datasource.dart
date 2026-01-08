import '../../../../core/storage/storage_interface.dart';
import '../../../../core/storage/storage_keys.dart';
import '../models/learning_topic_model.dart';

class LearningLocalDataSource {
  final StorageInterface storage;

  const LearningLocalDataSource(this.storage);

  // Topic operations
  Future<void> saveTopic(LearningTopicModel topic) async {
    final topics = await getAllTopics();
    topics.removeWhere((t) => t.id == topic.id);
    topics.add(topic);
    
    final topicsJson = topics.map((t) => t.toJson()).toList();
    await storage.write(StorageKeys.learningTopics, topicsJson);
  }

  Future<List<LearningTopicModel>> getAllTopics() async {
    final topicsJson = await storage.read<List<dynamic>>(StorageKeys.learningTopics);
    if (topicsJson == null) return [];
    
    return topicsJson
        .map((json) => LearningTopicModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<LearningTopicModel>> getTopicsBySubject(String subject) async {
    final allTopics = await getAllTopics();
    return allTopics.where((topic) => topic.subject == subject).toList();
  }

  Future<LearningTopicModel?> getTopicById(String id) async {
    final allTopics = await getAllTopics();
    try {
      return allTopics.firstWhere((topic) => topic.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteTopic(String id) async {
    final topics = await getAllTopics();
    topics.removeWhere((t) => t.id == id);
    
    final topicsJson = topics.map((t) => t.toJson()).toList();
    await storage.write(StorageKeys.learningTopics, topicsJson);
  }

  // Progress operations
  Future<Map<String, double>> getSubjectProgress() async {
    final topics = await getAllTopics();
    final subjectStats = <String, Map<String, int>>{};
    
    // Group topics by subject and count completed/total
    for (final topic in topics) {
      if (!subjectStats.containsKey(topic.subject)) {
        subjectStats[topic.subject] = {'total': 0, 'completed': 0};
      }
      subjectStats[topic.subject]!['total'] = 
          (subjectStats[topic.subject]!['total'] ?? 0) + 1;
      if (topic.completed) {
        subjectStats[topic.subject]!['completed'] = 
            (subjectStats[topic.subject]!['completed'] ?? 0) + 1;
      }
    }
    
    // Calculate progress percentages
    final progress = <String, double>{};
    for (final entry in subjectStats.entries) {
      final total = entry.value['total'] ?? 0;
      final completed = entry.value['completed'] ?? 0;
      progress[entry.key] = total > 0 ? (completed / total) * 100 : 0.0;
    }
    
    return progress;
  }

  Future<double> getOverallProgress() async {
    final topics = await getAllTopics();
    if (topics.isEmpty) return 0.0;
    
    final completedCount = topics.where((topic) => topic.completed).length;
    return (completedCount / topics.length) * 100;
  }

  Future<int> getCompletedTopicsCount() async {
    final topics = await getAllTopics();
    return topics.where((topic) => topic.completed).length;
  }

  Future<int> getTotalTopicsCount() async {
    final topics = await getAllTopics();
    return topics.length;
  }

  Future<List<String>> getAvailableSubjects() async {
    final topics = await getAllTopics();
    final subjects = topics.map((topic) => topic.subject).toSet().toList();
    subjects.sort();
    return subjects;
  }
}