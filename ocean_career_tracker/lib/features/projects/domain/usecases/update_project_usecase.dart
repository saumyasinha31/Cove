import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class UpdateProjectUseCase {
  final ProjectRepository repository;

  const UpdateProjectUseCase(this.repository);

  Future<void> call(ProjectEntity project) async {
    await repository.updateProject(project);
  }
}