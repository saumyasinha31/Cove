import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class GetAllProjectsUseCase {
  final ProjectRepository repository;

  const GetAllProjectsUseCase(this.repository);

  Future<List<ProjectEntity>> call() async {
    return await repository.getAllProjects();
  }
}