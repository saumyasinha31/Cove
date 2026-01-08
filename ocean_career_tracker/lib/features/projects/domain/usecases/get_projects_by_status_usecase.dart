import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class GetProjectsByStatusUseCase {
  final ProjectRepository repository;

  const GetProjectsByStatusUseCase(this.repository);

  Future<List<ProjectEntity>> call(String status) async {
    return await repository.getProjectsByStatus(status);
  }
}