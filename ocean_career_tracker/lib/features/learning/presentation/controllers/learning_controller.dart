import 'package:get/get.dart';
import '../../domain/entities/learning_topic_entity.dart';
import '../../domain/usecases/add_learning_topic_usecase.dart';
import '../../domain/usecases/update_learning_topic_usecase.dart';
import '../../domain/usecases/get_topics_by_subject_usecase.dart';
import '../../domain/usecases/get_subject_progress_usecase.dart';
import '../../domain/usecases/get_all_topics_usecase.dart';
import '../../domain/usecases/delete_learning_topic_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class LearningController extends GetxController {
  final AddLearningTopicUseCase addLearningTopicUseCase;
  final UpdateLearningTopicUseCase updateLearningTopicUseCase;
  final GetTopicsBySubjectUseCase getTopicsBySubjectUseCase;
  final GetSubjectProgressUseCase getSubjectProgressUseCase;
  final GetAllTopicsUseCase getAllTopicsUseCase;
  final DeleteLearningTopicUseCase deleteLearningTopicUseCase;

  LearningController({
    required this.addLearningTopicUseCase,
    required this.updateLearningTopicUseCase,
    required this.getTopicsBySubjectUseCase,
    required this.getSubjectProgressUseCase,
    required this.getAllTopicsUseCase,
    required this.deleteLearningTopicUseCase,
  });

  // Observable state
  final _topics = <LearningTopicEntity>[].obs;
  final _subjectProgress = <String, double>{}.obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Form state
  final _selectedSubject = 'System Design'.obs;

  // Available subjects
  final List<String> subjects = [
    'System Design',
    'Operating Systems',
    'Computer Networks',
    'Database Management Systems',
    'Data Structures',
    'Algorithms',
    'Object Oriented Programming',
    'Software Engineering',
    'Computer Architecture',
    'Compiler Design',
  ];

  // Getters
  List<LearningTopicEntity> get topics => _topics;
  Map<String, double> get subjectProgress => _subjectProgress;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
  String get selectedSubject => _selectedSubject.value;

  // Computed properties
  List<LearningTopicEntity> get topicsForSelectedSubject {
    return topics.where((topic) => topic.subject == selectedSubject).toList();
  }

  double get overallProgress {
    if (subjectProgress.isEmpty) return 0.0;
    final totalProgress = subjectProgress.values.fold(0.0, (sum, progress) => sum + progress);
    return totalProgress / subjectProgress.length;
  }

  int get totalTopicsCount => topics.length;

  int get completedTopicsCount => topics.where((topic) => topic.completed).length;

  Map<String, int> get subjectTopicCounts {
    final counts = <String, int>{};
    for (final topic in topics) {
      counts[topic.subject] = (counts[topic.subject] ?? 0) + 1;
    }
    return counts;
  }

  Map<String, int> get subjectCompletedCounts {
    final counts = <String, int>{};
    for (final topic in topics.where((t) => t.completed)) {
      counts[topic.subject] = (counts[topic.subject] ?? 0) + 1;
    }
    return counts;
  }

  @override
  void onInit() {
    super.onInit();
    loadLearningData();
  }

  /// Load all learning data
  Future<void> loadLearningData() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      // Load all topics
      final allTopics = await getAllTopicsUseCase();
      _topics.value = allTopics;

      // Load subject progress
      final progress = await getSubjectProgressUseCase();
      _subjectProgress.value = progress;
    } catch (e) {
      _error.value = 'Failed to load learning data: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Add a new learning topic
  Future<void> addTopic({
    required String subject,
    required String topicName,
    String? notes,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final topic = LearningTopicEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        subject: subject,
        topicName: topicName,
        completed: false,
        notes: notes,
        completedDate: null,
      );

      await addLearningTopicUseCase(topic);
      _topics.add(topic);

      // Update subject progress
      await _updateSubjectProgress();

      Get.snackbar(
        'Success',
        'Topic added successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to add topic: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to add topic',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Toggle topic completion status
  Future<void> toggleTopicCompletion(LearningTopicEntity topic) async {
    try {
      final updatedTopic = topic.copyWith(
        completed: !topic.completed,
        completedDate: !topic.completed 
            ? app_date_utils.DateUtils.formatDateISO(DateTime.now())
            : null,
      );

      await updateLearningTopicUseCase(updatedTopic);

      // Update local state
      final index = _topics.indexWhere((t) => t.id == topic.id);
      if (index != -1) {
        _topics[index] = updatedTopic;
      }

      // Update subject progress
      await _updateSubjectProgress();

      Get.snackbar(
        'Success',
        topic.completed 
            ? 'Topic marked as incomplete'
            : 'Topic completed!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to update topic: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to update topic',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Update topic notes
  Future<void> updateTopicNotes(LearningTopicEntity topic, String notes) async {
    try {
      final updatedTopic = topic.copyWith(notes: notes);
      await updateLearningTopicUseCase(updatedTopic);

      // Update local state
      final index = _topics.indexWhere((t) => t.id == topic.id);
      if (index != -1) {
        _topics[index] = updatedTopic;
      }

      Get.snackbar(
        'Success',
        'Notes updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to update notes: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to update notes',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Delete a topic
  Future<void> deleteTopic(String topicId) async {
    try {
      await deleteLearningTopicUseCase(topicId);
      _topics.removeWhere((topic) => topic.id == topicId);

      // Update subject progress
      await _updateSubjectProgress();

      Get.snackbar(
        'Success',
        'Topic deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to delete topic: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to delete topic',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Set selected subject
  void setSelectedSubject(String subject) {
    _selectedSubject.value = subject;
  }

  /// Get topics by subject
  List<LearningTopicEntity> getTopicsBySubject(String subject) {
    return topics.where((topic) => topic.subject == subject).toList();
  }

  /// Get progress for a specific subject
  double getSubjectProgressValue(String subject) {
    return _subjectProgress[subject] ?? 0.0;
  }

  /// Update subject progress
  Future<void> _updateSubjectProgress() async {
    try {
      final progress = await getSubjectProgressUseCase();
      _subjectProgress.value = progress;
    } catch (e) {
      // Silently handle progress update errors
    }
  }

  /// Refresh learning data
  @override
  Future<void> refresh() async {
    await loadLearningData();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }

  /// Get topics that are completed
  List<LearningTopicEntity> get completedTopics {
    return topics.where((topic) => topic.completed).toList();
  }

  /// Get topics that are not completed
  List<LearningTopicEntity> get incompleteTopics {
    return topics.where((topic) => !topic.completed).toList();
  }

  /// Get recent topics (last 10)
  List<LearningTopicEntity> get recentTopics {
    final sortedTopics = List<LearningTopicEntity>.from(topics);
    sortedTopics.sort((a, b) {
      // Sort by completion date if available, otherwise by topic name
      if (a.completedDate != null && b.completedDate != null) {
        return b.completedDate!.compareTo(a.completedDate!);
      } else if (a.completedDate != null) {
        return -1;
      } else if (b.completedDate != null) {
        return 1;
      } else {
        return a.topicName.compareTo(b.topicName);
      }
    });
    return sortedTopics.take(10).toList();
  }
}