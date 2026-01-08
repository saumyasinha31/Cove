import '../repositories/dsa_repository.dart';

class GetProblemStatsUseCase {
  final DSARepository repository;

  const GetProblemStatsUseCase(this.repository);

  Future<Map<String, int>> call() async {
    return await repository.getProblemStatsByPlatform();
  }

  Future<int> getTotalProblemsCount() async {
    return await repository.getTotalProblemsCount();
  }
}