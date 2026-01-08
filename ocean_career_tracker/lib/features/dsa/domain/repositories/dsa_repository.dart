import '../entities/problem_entity.dart';
import '../entities/contest_entity.dart';
import '../entities/rating_history_entity.dart';

abstract class DSARepository {
  // Problem operations
  Future<void> addProblem(ProblemEntity problem);
  Future<List<ProblemEntity>> getAllProblems();
  Future<List<ProblemEntity>> getProblemsByPlatform(String platform);
  Future<void> deleteProblem(String id);

  // Contest operations
  Future<void> addContest(ContestEntity contest);
  Future<List<ContestEntity>> getAllContests();
  Future<List<ContestEntity>> getContestsByPlatform(String platform);
  Future<void> deleteContest(String id);

  // Rating history operations
  Future<RatingHistoryEntity?> getRatingHistory(String platform);
  Future<void> updateRatingHistory(RatingHistoryEntity ratingHistory);

  // Statistics
  Future<Map<String, int>> getProblemStatsByPlatform();
  Future<int> getTotalProblemsCount();
}