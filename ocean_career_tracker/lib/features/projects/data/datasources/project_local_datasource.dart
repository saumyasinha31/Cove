import '../../../../core/storage/storage_interface.dart';
import '../../../../core/storage/storage_keys.dart';
import '../models/project_model.dart';

class ProjectLocalDataSource {
  final StorageInterface storage;

  const ProjectLocalDataSource(this.storage);

  // Project CRUD operations
  Future<void> saveProject(ProjectModel project) async {
    final projects = await getAllProjects();
    projects.removeWhere((p) => p.id == project.id);
    projects.add(project);
    
    final projectsJson = projects.map((p) => p.toJson()).toList();
    await storage.write(StorageKeys.projects, projectsJson);
  }

  Future<List<ProjectModel>> getAllProjects() async {
    final projectsJson = await storage.read<List<dynamic>>(StorageKeys.projects);
    if (projectsJson == null) return [];
    
    return projectsJson
        .map((json) => ProjectModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<ProjectModel?> getProjectById(String id) async {
    final projects = await getAllProjects();
    try {
      return projects.firstWhere((project) => project.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteProject(String id) async {
    final projects = await getAllProjects();
    projects.removeWhere((p) => p.id == id);
    
    final projectsJson = projects.map((p) => p.toJson()).toList();
    await storage.write(StorageKeys.projects, projectsJson);
  }

  // Project filtering and statistics
  Future<List<ProjectModel>> getProjectsByStatus(String status) async {
    final allProjects = await getAllProjects();
    return allProjects.where((project) => project.status == status).toList();
  }

  Future<Map<String, int>> getProjectCountByStatus() async {
    final projects = await getAllProjects();
    final stats = <String, int>{};
    
    for (final project in projects) {
      stats[project.status] = (stats[project.status] ?? 0) + 1;
    }
    
    return stats;
  }

  Future<double> getOverallProgress() async {
    final projects = await getAllProjects();
    if (projects.isEmpty) return 0.0;
    
    final totalProgress = projects.fold<double>(0.0, (sum, project) => sum + project.progress);
    return totalProgress / projects.length;
  }
}