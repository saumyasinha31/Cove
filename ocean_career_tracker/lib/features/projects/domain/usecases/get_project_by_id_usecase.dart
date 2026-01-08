import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class GetProjectByIdUseCase {
  final ProjectRepository repository;

  const GetProjectByIdUseCase(this.repository);

  Future<ProjectEntity?> call(String id) async {
    return await repository.getProjectById(id);
  }
}