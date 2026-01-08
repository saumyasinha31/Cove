import 'package:get/get.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/usecases/create_project_usecase.dart';
import '../../domain/usecases/get_all_projects_usecase.dart';
import '../../domain/usecases/get_project_by_id_usecase.dart';
import '../../domain/usecases/update_project_usecase.dart';
import '../../domain/usecases/delete_project_usecase.dart';
import '../../domain/usecases/get_projects_by_status_usecase.dart';
import '../../domain/usecases/get_project_stats_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class ProjectController extends GetxController {
  final CreateProjectUseCase createProjectUseCase;
  final GetAllProjectsUseCase getAllProjectsUseCase;
  final GetProjectByIdUseCase getProjectByIdUseCase;
  final UpdateProjectUseCase updateProjectUseCase;
  final DeleteProjectUseCase deleteProjectUseCase;
  final GetProjectsByStatusUseCase getProjectsByStatusUseCase;
  final GetProjectStatsUseCase getProjectStatsUseCase;

  ProjectController({
    required this.createProjectUseCase,
    required this.getAllProjectsUseCase,
    required this.getProjectByIdUseCase,
    required this.updateProjectUseCase,
    required this.deleteProjectUseCase,
    required this.getProjectsByStatusUseCase,
    required this.getProjectStatsUseCase,
  });

  // Observable state
  final _projects = <ProjectEntity>[].obs;
  final _projectStats = <String, int>{}.obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Form state
  final _selectedStatus = 'Planning'.obs;
  final _selectedProject = Rxn<ProjectEntity>();

  // Getters
  List<ProjectEntity> get projects => _projects;
  Map<String, int> get projectStats => _projectStats;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
  String get selectedStatus => _selectedStatus.value;
  ProjectEntity? get selectedProject => _selectedProject.value;

  // Status options
  final List<String> statusOptions = ['Planning', 'In Progress', 'Completed', 'On Hold'];

  // Computed properties
  List<ProjectEntity> get activeProjects {
    return projects.where((project) => 
      project.status == 'Planning' || project.status == 'In Progress'
    ).toList();
  }

  List<ProjectEntity> get completedProjects {
    return projects.where((project) => project.status == 'Completed').toList();
  }

  List<ProjectEntity> get recentProjects {
    final sortedProjects = List<ProjectEntity>.from(projects);
    sortedProjects.sort((a, b) => b.startDate.compareTo(a.startDate));
    return sortedProjects.take(5).toList();
  }

  double get overallProgress {
    if (projects.isEmpty) return 0.0;
    final totalProgress = projects.fold<double>(0.0, (sum, project) => sum + project.progress);
    return (totalProgress / projects.length) * 100;
  }

  int get totalProjectsCount => projects.length;

  @override
  void onInit() {
    super.onInit();
    loadProjects();
  }

  /// Load all projects
  Future<void> loadProjects() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final projectsList = await getAllProjectsUseCase();
      _projects.value = projectsList;

      // Load project statistics
      final stats = await getProjectStatsUseCase();
      _projectStats.value = stats;
    } catch (e) {
      _error.value = 'Failed to load projects: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Create a new project
  Future<void> createProject({
    required String name,
    required String description,
    required String status,
    required double progress,
    required List<String> technologies,
    String? repositoryUrl,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final project = ProjectEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        description: description,
        status: status,
        progress: progress,
        startDate: app_date_utils.DateUtils.formatDateISO(DateTime.now()),
        technologies: technologies,
        repositoryUrl: repositoryUrl,
      );

      await createProjectUseCase(project);
      _projects.add(project);

      // Update statistics
      _projectStats[status] = (_projectStats[status] ?? 0) + 1;

      Get.snackbar(
        'Success',
        'Project created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to create project: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to create project',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Update an existing project
  Future<void> updateProject(ProjectEntity project) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await updateProjectUseCase(project);
      
      // Update local list
      final index = _projects.indexWhere((p) => p.id == project.id);
      if (index != -1) {
        _projects[index] = project;
      }

      // Refresh statistics
      final stats = await getProjectStatsUseCase();
      _projectStats.value = stats;

      Get.snackbar(
        'Success',
        'Project updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to update project: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to update project',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Delete a project
  Future<void> deleteProject(String id) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await deleteProjectUseCase(id);
      _projects.removeWhere((project) => project.id == id);

      // Refresh statistics
      final stats = await getProjectStatsUseCase();
      _projectStats.value = stats;

      Get.snackbar(
        'Success',
        'Project deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to delete project: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to delete project',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Get projects by status
  List<ProjectEntity> getProjectsByStatus(String status) {
    return projects.where((project) => project.status == status).toList();
  }

  /// Set selected status
  void setSelectedStatus(String status) {
    _selectedStatus.value = status;
  }

  /// Set selected project
  void setSelectedProject(ProjectEntity? project) {
    _selectedProject.value = project;
  }

  /// Update project progress
  Future<void> updateProjectProgress(String id, double progress) async {
    final project = projects.firstWhereOrNull((p) => p.id == id);
    if (project != null) {
      final updatedProject = project.copyWith(progress: progress);
      await updateProject(updatedProject);
    }
  }

  /// Update project status
  Future<void> updateProjectStatus(String id, String status) async {
    final project = projects.firstWhereOrNull((p) => p.id == id);
    if (project != null) {
      final updatedProject = project.copyWith(
        status: status,
        endDate: status == 'Completed' 
          ? app_date_utils.DateUtils.formatDateISO(DateTime.now())
          : project.endDate,
      );
      await updateProject(updatedProject);
    }
  }

  /// Refresh projects data
  @override
  Future<void> refresh() async {
    await loadProjects();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }
}