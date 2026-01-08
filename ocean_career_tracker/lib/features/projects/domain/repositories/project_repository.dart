import '../entities/project_entity.dart';

abstract class ProjectRepository {
  // Project CRUD operations
  Future<void> createProject(ProjectEntity project);
  Future<List<ProjectEntity>> getAllProjects();
  Future<ProjectEntity?> getProjectById(String id);
  Future<void> updateProject(ProjectEntity project);
  Future<void> deleteProject(String id);

  // Project filtering and statistics
  Future<List<ProjectEntity>> getProjectsByStatus(String status);
  Future<Map<String, int>> getProjectCountByStatus();
  Future<double> getOverallProgress();
}