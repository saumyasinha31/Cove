import 'package:get/get.dart';
import '../../domain/entities/interview_question_entity.dart';
import '../../domain/usecases/add_question_usecase.dart';
import '../../domain/usecases/get_all_questions_usecase.dart';
import '../../domain/usecases/update_question_usecase.dart';
import '../../domain/usecases/delete_question_usecase.dart';
import '../../domain/usecases/search_questions_usecase.dart';
import '../../domain/usecases/get_questions_by_category_usecase.dart';
import '../../domain/usecases/mark_question_reviewed_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class InterviewQuestionController extends GetxController {
  final AddQuestionUseCase addQuestionUseCase;
  final GetAllQuestionsUseCase getAllQuestionsUseCase;
  final UpdateQuestionUseCase updateQuestionUseCase;
  final DeleteQuestionUseCase deleteQuestionUseCase;
  final SearchQuestionsUseCase searchQuestionsUseCase;
  final GetQuestionsByCategoryUseCase getQuestionsByCategoryUseCase;
  final MarkQuestionReviewedUseCase markQuestionReviewedUseCase;

  InterviewQuestionController({
    required this.addQuestionUseCase,
    required this.getAllQuestionsUseCase,
    required this.updateQuestionUseCase,
    required this.deleteQuestionUseCase,
    required this.searchQuestionsUseCase,
    required this.getQuestionsByCategoryUseCase,
    required this.markQuestionReviewedUseCase,
  });

  // Observable state
  final _allQuestions = <InterviewQuestionEntity>[].obs;
  final _filteredQuestions = <InterviewQuestionEntity>[].obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Search and filter state
  final _searchQuery = ''.obs;
  final _selectedCategory = 'All'.obs;
  final _selectedDifficulty = 'All'.obs;
  final _showOnlyUnreviewed = false.obs;

  // Form state
  final _selectedQuestionForEdit = Rxn<InterviewQuestionEntity>();

  // Getters
  List<InterviewQuestionEntity> get allQuestions => _allQuestions;
  List<InterviewQuestionEntity> get filteredQuestions => _filteredQuestions;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
  String get searchQuery => _searchQuery.value;
  String get selectedCategory => _selectedCategory.value;
  String get selectedDifficulty => _selectedDifficulty.value;
  bool get showOnlyUnreviewed => _showOnlyUnreviewed.value;
  InterviewQuestionEntity? get selectedQuestionForEdit => _selectedQuestionForEdit.value;

  // Category and difficulty options
  final List<String> categories = ['All', 'Technical', 'Behavioral', 'System Design'];
  final List<String> difficulties = ['All', 'Easy', 'Medium', 'Hard'];

  // Computed properties
  List<InterviewQuestionEntity> get technicalQuestions {
    return allQuestions.where((q) => q.category == 'Technical').toList();
  }

  List<InterviewQuestionEntity> get behavioralQuestions {
    return allQuestions.where((q) => q.category == 'Behavioral').toList();
  }

  List<InterviewQuestionEntity> get systemDesignQuestions {
    return allQuestions.where((q) => q.category == 'System Design').toList();
  }

  List<InterviewQuestionEntity> get reviewedQuestions {
    return allQuestions.where((q) => q.reviewed).toList();
  }

  List<InterviewQuestionEntity> get unreviewedQuestions {
    return allQuestions.where((q) => !q.reviewed).toList();
  }

  Map<String, int> get questionCountByCategory {
    final counts = <String, int>{};
    for (final question in allQuestions) {
      counts[question.category] = (counts[question.category] ?? 0) + 1;
    }
    return counts;
  }

  Map<String, int> get questionCountByDifficulty {
    final counts = <String, int>{};
    for (final question in allQuestions) {
      counts[question.difficulty] = (counts[question.difficulty] ?? 0) + 1;
    }
    return counts;
  }

  double get reviewProgress {
    if (allQuestions.isEmpty) return 0.0;
    return (reviewedQuestions.length / allQuestions.length) * 100;
  }

  @override
  void onInit() {
    super.onInit();
    loadQuestions();
    
    // Set up reactive filtering
    ever(_searchQuery, (_) => _applyFilters());
    ever(_selectedCategory, (_) => _applyFilters());
    ever(_selectedDifficulty, (_) => _applyFilters());
    ever(_showOnlyUnreviewed, (_) => _applyFilters());
  }

  /// Load all questions
  Future<void> loadQuestions() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final questions = await getAllQuestionsUseCase();
      _allQuestions.value = questions;
      _applyFilters();
    } catch (e) {
      _error.value = 'Failed to load questions: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Add a new question
  Future<void> addQuestion({
    required String question,
    required String category,
    required String difficulty,
    String? answer,
    String? notes,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final newQuestion = InterviewQuestionEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        question: question,
        category: category,
        difficulty: difficulty,
        reviewed: false,
        answer: answer,
        notes: notes,
        dateAdded: app_date_utils.DateUtils.formatDateISO(DateTime.now()),
      );

      await addQuestionUseCase(newQuestion);
      _allQuestions.add(newQuestion);
      _applyFilters();

      Get.snackbar(
        'Success',
        'Question added successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to add question: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to add question',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Update an existing question
  Future<void> updateQuestion(InterviewQuestionEntity updatedQuestion) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await updateQuestionUseCase(updatedQuestion);
      
      final index = _allQuestions.indexWhere((q) => q.id == updatedQuestion.id);
      if (index != -1) {
        _allQuestions[index] = updatedQuestion;
        _applyFilters();
      }

      Get.snackbar(
        'Success',
        'Question updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to update question: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to update question',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Delete a question
  Future<void> deleteQuestion(String id) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await deleteQuestionUseCase(id);
      _allQuestions.removeWhere((q) => q.id == id);
      _applyFilters();

      Get.snackbar(
        'Success',
        'Question deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to delete question: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to delete question',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Toggle question reviewed status
  Future<void> toggleQuestionReviewed(String id) async {
    try {
      final question = _allQuestions.firstWhere((q) => q.id == id);
      final newReviewedStatus = !question.reviewed;
      
      await markQuestionReviewedUseCase(id, newReviewedStatus);
      
      final index = _allQuestions.indexWhere((q) => q.id == id);
      if (index != -1) {
        _allQuestions[index] = question.copyWith(reviewed: newReviewedStatus);
        _applyFilters();
      }
    } catch (e) {
      _error.value = 'Failed to update question status: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to update question status',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Set search query
  void setSearchQuery(String query) {
    _searchQuery.value = query;
  }

  /// Set selected category filter
  void setSelectedCategory(String category) {
    _selectedCategory.value = category;
  }

  /// Set selected difficulty filter
  void setSelectedDifficulty(String difficulty) {
    _selectedDifficulty.value = difficulty;
  }

  /// Toggle show only unreviewed filter
  void toggleShowOnlyUnreviewed() {
    _showOnlyUnreviewed.value = !_showOnlyUnreviewed.value;
  }

  /// Set question for editing
  void setQuestionForEdit(InterviewQuestionEntity? question) {
    _selectedQuestionForEdit.value = question;
  }

  /// Clear all filters
  void clearFilters() {
    _searchQuery.value = '';
    _selectedCategory.value = 'All';
    _selectedDifficulty.value = 'All';
    _showOnlyUnreviewed.value = false;
  }

  /// Apply current filters to questions
  void _applyFilters() {
    var filtered = List<InterviewQuestionEntity>.from(_allQuestions);

    // Apply search filter
    if (_searchQuery.value.isNotEmpty) {
      final query = _searchQuery.value.toLowerCase();
      filtered = filtered.where((question) {
        return question.question.toLowerCase().contains(query) ||
               question.category.toLowerCase().contains(query) ||
               (question.answer?.toLowerCase().contains(query) ?? false) ||
               (question.notes?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // Apply category filter
    if (_selectedCategory.value != 'All') {
      filtered = filtered.where((question) => 
          question.category == _selectedCategory.value).toList();
    }

    // Apply difficulty filter
    if (_selectedDifficulty.value != 'All') {
      filtered = filtered.where((question) => 
          question.difficulty == _selectedDifficulty.value).toList();
    }

    // Apply reviewed status filter
    if (_showOnlyUnreviewed.value) {
      filtered = filtered.where((question) => !question.reviewed).toList();
    }

    // Sort by date added (newest first)
    filtered.sort((a, b) => b.dateAdded.compareTo(a.dateAdded));

    _filteredQuestions.value = filtered;
  }

  /// Refresh questions data
  @override
  Future<void> refresh() async {
    await loadQuestions();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }
}