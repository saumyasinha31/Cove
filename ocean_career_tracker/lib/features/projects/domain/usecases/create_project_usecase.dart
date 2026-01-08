import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class CreateProjectUseCase {
  final ProjectRepository repository;

  const CreateProjectUseCase(this.repository);

  Future<void> call(ProjectEntity project) async {
    await repository.createProject(project);
  }
}