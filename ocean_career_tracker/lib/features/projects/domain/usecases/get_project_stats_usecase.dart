import '../repositories/project_repository.dart';

class GetProjectStatsUseCase {
  final ProjectRepository repository;

  const GetProjectStatsUseCase(this.repository);

  Future<Map<String, int>> call() async {
    return await repository.getProjectCountByStatus();
  }
}