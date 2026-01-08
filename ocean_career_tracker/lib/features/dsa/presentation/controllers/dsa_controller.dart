import 'package:get/get.dart';
import '../../domain/entities/problem_entity.dart';
import '../../domain/entities/contest_entity.dart';
import '../../domain/entities/rating_history_entity.dart';
import '../../domain/usecases/add_problem_usecase.dart';
import '../../domain/usecases/add_contest_usecase.dart';
import '../../domain/usecases/get_rating_history_usecase.dart';
import '../../domain/usecases/get_problem_stats_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class DSAController extends GetxController {
  final AddProblemUseCase addProblemUseCase;
  final AddContestUseCase addContestUseCase;
  final GetRatingHistoryUseCase getRatingHistoryUseCase;
  final GetProblemStatsUseCase getProblemStatsUseCase;

  DSAController({
    required this.addProblemUseCase,
    required this.addContestUseCase,
    required this.getRatingHistoryUseCase,
    required this.getProblemStatsUseCase,
  });

  // Observable state
  final _problems = <ProblemEntity>[].obs;
  final _contests = <ContestEntity>[].obs;
  final _ratingHistories = <String, RatingHistoryEntity>{}.obs;
  final _problemStats = <String, int>{}.obs;
  final _totalProblemsCount = 0.obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Form state
  final _selectedPlatform = 'LeetCode'.obs;
  final _selectedDifficulty = 'Easy'.obs;

  // Theory topics state
  final _theoryTopics = <String, bool>{
    'Arrays': false,
    'Linked Lists': false,
    'Stacks': false,
    'Queues': false,
    'Trees': false,
    'Graphs': false,
    'Dynamic Programming': false,
    'Greedy Algorithms': false,
    'Backtracking': false,
    'Sorting': false,
    'Searching': false,
    'Hash Tables': false,
    'Heaps': false,
    'Tries': false,
    'Segment Trees': false,
  }.obs;

  // Getters
  List<ProblemEntity> get problems => _problems;
  List<ContestEntity> get contests => _contests;
  Map<String, RatingHistoryEntity> get ratingHistories => _ratingHistories;
  Map<String, int> get problemStats => _problemStats;
  int get totalProblemsCount => _totalProblemsCount.value;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
  String get selectedPlatform => _selectedPlatform.value;
  String get selectedDifficulty => _selectedDifficulty.value;
  Map<String, bool> get theoryTopics => _theoryTopics;

  // Platform and difficulty options
  final List<String> platforms = ['LeetCode', 'Codeforces', 'CodeChef', 'HackerRank', 'AtCoder'];
  final List<String> difficulties = ['Easy', 'Medium', 'Hard'];

  // Computed properties
  List<ProblemEntity> get recentProblems {
    final sortedProblems = List<ProblemEntity>.from(problems);
    sortedProblems.sort((a, b) => b.date.compareTo(a.date));
    return sortedProblems.take(10).toList();
  }

  List<ContestEntity> get recentContests {
    final sortedContests = List<ContestEntity>.from(contests);
    sortedContests.sort((a, b) => b.date.compareTo(a.date));
    return sortedContests.take(5).toList();
  }

  double get theoryProgress {
    final completedTopics = theoryTopics.values.where((completed) => completed).length;
    return (completedTopics / theoryTopics.length) * 100;
  }

  @override
  void onInit() {
    super.onInit();
    loadDSAData();
  }

  /// Load all DSA data
  Future<void> loadDSAData() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      // Load problem statistics
      final stats = await getProblemStatsUseCase();
      _problemStats.value = stats;
      
      final totalCount = await getProblemStatsUseCase.getTotalProblemsCount();
      _totalProblemsCount.value = totalCount;

      // Load rating histories for all platforms
      for (final platform in platforms) {
        final history = await getRatingHistoryUseCase(platform);
        if (history != null) {
          _ratingHistories[platform] = history;
        }
      }
    } catch (e) {
      _error.value = 'Failed to load DSA data: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Add a new problem
  Future<void> addProblem({
    required String title,
    required String platform,
    required String difficulty,
    required List<String> tags,
    String? notes,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final problem = ProblemEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        platform: platform,
        difficulty: difficulty,
        date: app_date_utils.DateUtils.formatDateISO(DateTime.now()),
        tags: tags,
        notes: notes,
      );

      await addProblemUseCase(problem);
      _problems.add(problem);

      // Update statistics
      _problemStats[platform] = (_problemStats[platform] ?? 0) + 1;
      _totalProblemsCount.value++;

      Get.snackbar(
        'Success',
        'Problem added successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to add problem: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to add problem',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Add a new contest
  Future<void> addContest({
    required String name,
    required String platform,
    required int rank,
    required int ratingChange,
    required int newRating,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final contest = ContestEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        platform: platform,
        date: app_date_utils.DateUtils.formatDateISO(DateTime.now()),
        rank: rank,
        ratingChange: ratingChange,
        newRating: newRating,
      );

      await addContestUseCase(contest);
      _contests.add(contest);

      // Update rating history
      final currentHistory = _ratingHistories[platform];
      final newHistory = currentHistory?.history ?? <RatingPoint>[];
      newHistory.add(RatingPoint(
        date: contest.date,
        rating: newRating,
      ));

      _ratingHistories[platform] = RatingHistoryEntity(
        platform: platform,
        history: newHistory,
      );

      Get.snackbar(
        'Success',
        'Contest added successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to add contest: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to add contest',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Toggle theory topic completion
  void toggleTheoryTopic(String topic) {
    _theoryTopics[topic] = !(_theoryTopics[topic] ?? false);
  }

  /// Set selected platform
  void setSelectedPlatform(String platform) {
    _selectedPlatform.value = platform;
  }

  /// Set selected difficulty
  void setSelectedDifficulty(String difficulty) {
    _selectedDifficulty.value = difficulty;
  }

  /// Get problems by platform
  List<ProblemEntity> getProblemsByPlatform(String platform) {
    return problems.where((problem) => problem.platform == platform).toList();
  }

  /// Get contests by platform
  List<ContestEntity> getContestsByPlatform(String platform) {
    return contests.where((contest) => contest.platform == platform).toList();
  }

  /// Get rating history for platform
  RatingHistoryEntity? getRatingHistoryForPlatform(String platform) {
    return _ratingHistories[platform];
  }

  /// Refresh DSA data
  @override
  Future<void> refresh() async {
    await loadDSAData();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }
}