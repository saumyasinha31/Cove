import '../../domain/entities/problem_entity.dart';
import '../../domain/entities/contest_entity.dart';
import '../../domain/entities/rating_history_entity.dart';
import '../../domain/repositories/dsa_repository.dart';
import '../datasources/dsa_local_datasource.dart';
import '../models/problem_model.dart';
import '../models/contest_model.dart';
import '../models/rating_history_model.dart';

class DSARepositoryImpl implements DSARepository {
  final DSALocalDataSource localDataSource;

  const DSARepositoryImpl(this.localDataSource);

  @override
  Future<void> addProblem(ProblemEntity problem) async {
    final problemModel = ProblemModel.fromEntity(problem);
    await localDataSource.saveProblem(problemModel);
  }

  @override
  Future<List<ProblemEntity>> getAllProblems() async {
    final problemModels = await localDataSource.getAllProblems();
    return problemModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ProblemEntity>> getProblemsByPlatform(String platform) async {
    final problemModels = await localDataSource.getProblemsByPlatform(platform);
    return problemModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> deleteProblem(String id) async {
    await localDataSource.deleteProblem(id);
  }

  @override
  Future<void> addContest(ContestEntity contest) async {
    final contestModel = ContestModel.fromEntity(contest);
    await localDataSource.saveContest(contestModel);
  }

  @override
  Future<List<ContestEntity>> getAllContests() async {
    final contestModels = await localDataSource.getAllContests();
    return contestModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ContestEntity>> getContestsByPlatform(String platform) async {
    final contestModels = await localDataSource.getContestsByPlatform(platform);
    return contestModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> deleteContest(String id) async {
    await localDataSource.deleteContest(id);
  }

  @override
  Future<RatingHistoryEntity?> getRatingHistory(String platform) async {
    final ratingHistoryModel = await localDataSource.getRatingHistory(platform);
    return ratingHistoryModel?.toEntity();
  }

  @override
  Future<void> updateRatingHistory(RatingHistoryEntity ratingHistory) async {
    final ratingHistoryModel = RatingHistoryModel.fromEntity(ratingHistory);
    await localDataSource.saveRatingHistory(ratingHistoryModel);
  }

  @override
  Future<Map<String, int>> getProblemStatsByPlatform() async {
    return await localDataSource.getProblemStatsByPlatform();
  }

  @override
  Future<int> getTotalProblemsCount() async {
    return await localDataSource.getTotalProblemsCount();
  }
}