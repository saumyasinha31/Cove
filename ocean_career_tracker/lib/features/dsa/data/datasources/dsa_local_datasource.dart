import '../../../../core/storage/storage_interface.dart';
import '../../../../core/storage/storage_keys.dart';
import '../models/problem_model.dart';
import '../models/contest_model.dart';
import '../models/rating_history_model.dart';

class DSALocalDataSource {
  final StorageInterface storage;

  const DSALocalDataSource(this.storage);

  // Problem operations
  Future<void> saveProblem(ProblemModel problem) async {
    final problems = await getAllProblems();
    problems.removeWhere((p) => p.id == problem.id);
    problems.add(problem);
    
    final problemsJson = problems.map((p) => p.toJson()).toList();
    await storage.write(StorageKeys.dsaProblems, problemsJson);
  }

  Future<List<ProblemModel>> getAllProblems() async {
    final problemsJson = await storage.read<List<dynamic>>(StorageKeys.dsaProblems);
    if (problemsJson == null) return [];
    
    return problemsJson
        .map((json) => ProblemModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<ProblemModel>> getProblemsByPlatform(String platform) async {
    final allProblems = await getAllProblems();
    return allProblems.where((problem) => problem.platform == platform).toList();
  }

  Future<void> deleteProblem(String id) async {
    final problems = await getAllProblems();
    problems.removeWhere((p) => p.id == id);
    
    final problemsJson = problems.map((p) => p.toJson()).toList();
    await storage.write(StorageKeys.dsaProblems, problemsJson);
  }

  // Contest operations
  Future<void> saveContest(ContestModel contest) async {
    final contests = await getAllContests();
    contests.removeWhere((c) => c.id == contest.id);
    contests.add(contest);
    
    final contestsJson = contests.map((c) => c.toJson()).toList();
    await storage.write(StorageKeys.dsaContests, contestsJson);
  }

  Future<List<ContestModel>> getAllContests() async {
    final contestsJson = await storage.read<List<dynamic>>(StorageKeys.dsaContests);
    if (contestsJson == null) return [];
    
    return contestsJson
        .map((json) => ContestModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<ContestModel>> getContestsByPlatform(String platform) async {
    final allContests = await getAllContests();
    return allContests.where((contest) => contest.platform == platform).toList();
  }

  Future<void> deleteContest(String id) async {
    final contests = await getAllContests();
    contests.removeWhere((c) => c.id == id);
    
    final contestsJson = contests.map((c) => c.toJson()).toList();
    await storage.write(StorageKeys.dsaContests, contestsJson);
  }

  // Rating history operations
  Future<RatingHistoryModel?> getRatingHistory(String platform) async {
    final ratingHistoryJson = await storage.read<Map<String, dynamic>>(
      '${StorageKeys.dsaRatingHistory}_$platform'
    );
    
    if (ratingHistoryJson == null) return null;
    return RatingHistoryModel.fromJson(ratingHistoryJson);
  }

  Future<void> saveRatingHistory(RatingHistoryModel ratingHistory) async {
    await storage.write(
      '${StorageKeys.dsaRatingHistory}_${ratingHistory.platform}',
      ratingHistory.toJson(),
    );
  }

  // Statistics operations
  Future<Map<String, int>> getProblemStatsByPlatform() async {
    final problems = await getAllProblems();
    final stats = <String, int>{};
    
    for (final problem in problems) {
      stats[problem.platform] = (stats[problem.platform] ?? 0) + 1;
    }
    
    return stats;
  }

  Future<int> getTotalProblemsCount() async {
    final problems = await getAllProblems();
    return problems.length;
  }
}