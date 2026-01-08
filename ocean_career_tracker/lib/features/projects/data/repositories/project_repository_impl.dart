import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/project_local_datasource.dart';
import '../models/project_model.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectLocalDataSource localDataSource;

  const ProjectRepositoryImpl(this.localDataSource);

  @override
  Future<void> createProject(ProjectEntity project) async {
    final projectModel = ProjectModel.fromEntity(project);
    await localDataSource.saveProject(projectModel);
  }

  @override
  Future<List<ProjectEntity>> getAllProjects() async {
    final projectModels = await localDataSource.getAllProjects();
    return projectModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<ProjectEntity?> getProjectById(String id) async {
    final projectModel = await localDataSource.getProjectById(id);
    return projectModel?.toEntity();
  }

  @override
  Future<void> updateProject(ProjectEntity project) async {
    final projectModel = ProjectModel.fromEntity(project);
    await localDataSource.saveProject(projectModel);
  }

  @override
  Future<void> deleteProject(String id) async {
    await localDataSource.deleteProject(id);
  }

  @override
  Future<List<ProjectEntity>> getProjectsByStatus(String status) async {
    final projectModels = await localDataSource.getProjectsByStatus(status);
    return projectModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Map<String, int>> getProjectCountByStatus() async {
    return await localDataSource.getProjectCountByStatus();
  }

  @override
  Future<double> getOverallProgress() async {
    return await localDataSource.getOverallProgress();
  }
}