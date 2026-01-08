import 'package:get/get.dart';
import '../../domain/entities/job_application_entity.dart';
import '../../domain/usecases/create_job_application_usecase.dart';
import '../../domain/usecases/get_all_job_applications_usecase.dart';
import '../../domain/usecases/get_job_application_by_id_usecase.dart';
import '../../domain/usecases/update_job_application_usecase.dart';
import '../../domain/usecases/delete_job_application_usecase.dart';
import '../../domain/usecases/get_job_applications_by_status_usecase.dart';
import '../../domain/usecases/get_job_application_stats_usecase.dart';
import '../../../../core/utils/date_utils.dart' as app_date_utils;

class JobApplicationController extends GetxController {
  final CreateJobApplicationUseCase createJobApplicationUseCase;
  final GetAllJobApplicationsUseCase getAllJobApplicationsUseCase;
  final GetJobApplicationByIdUseCase getJobApplicationByIdUseCase;
  final UpdateJobApplicationUseCase updateJobApplicationUseCase;
  final DeleteJobApplicationUseCase deleteJobApplicationUseCase;
  final GetJobApplicationsByStatusUseCase getJobApplicationsByStatusUseCase;
  final GetJobApplicationStatsUseCase getJobApplicationStatsUseCase;

  JobApplicationController({
    required this.createJobApplicationUseCase,
    required this.getAllJobApplicationsUseCase,
    required this.getJobApplicationByIdUseCase,
    required this.updateJobApplicationUseCase,
    required this.deleteJobApplicationUseCase,
    required this.getJobApplicationsByStatusUseCase,
    required this.getJobApplicationStatsUseCase,
  });

  // Observable state
  final _jobApplications = <JobApplicationEntity>[].obs;
  final _applicationStats = <String, int>{}.obs;
  final _isLoading = false.obs;
  final _error = RxnString();

  // Form state
  final _selectedStatus = 'Applied'.obs;
  final _selectedApplication = Rxn<JobApplicationEntity>();

  // Getters
  List<JobApplicationEntity> get jobApplications => _jobApplications;
  Map<String, int> get applicationStats => _applicationStats;
  bool get isLoading => _isLoading.value;
  String? get error => _error.value;
  String get selectedStatus => _selectedStatus.value;
  JobApplicationEntity? get selectedApplication => _selectedApplication.value;

  // Status options with color mapping
  final List<String> statusOptions = ['Applied', 'Interview', 'Offer', 'Rejected'];
  
  // Status colors for UI
  final Map<String, String> statusColors = {
    'Applied': '#3A9B9F',    // Teal
    'Interview': '#5BC0BE',  // Aqua
    'Offer': '#4CAF50',      // Success green
    'Rejected': '#EF5350',   // Error red
  };

  // Computed properties
  List<JobApplicationEntity> get activeApplications {
    return jobApplications.where((app) => 
      app.status == 'Applied' || app.status == 'Interview'
    ).toList();
  }

  List<JobApplicationEntity> get successfulApplications {
    return jobApplications.where((app) => app.status == 'Offer').toList();
  }

  List<JobApplicationEntity> get recentApplications {
    final sortedApplications = List<JobApplicationEntity>.from(jobApplications);
    sortedApplications.sort((a, b) => b.applicationDate.compareTo(a.applicationDate));
    return sortedApplications.take(5).toList();
  }

  double get successRate {
    if (jobApplications.isEmpty) return 0.0;
    final successfulCount = successfulApplications.length;
    return (successfulCount / jobApplications.length) * 100;
  }

  int get totalApplicationsCount => jobApplications.length;

  @override
  void onInit() {
    super.onInit();
    loadJobApplications();
  }

  /// Load all job applications
  Future<void> loadJobApplications() async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final applicationsList = await getAllJobApplicationsUseCase();
      _jobApplications.value = applicationsList;

      // Load application statistics
      final stats = await getJobApplicationStatsUseCase();
      _applicationStats.value = stats;
    } catch (e) {
      _error.value = 'Failed to load job applications: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  /// Create a new job application
  Future<void> createJobApplication({
    required String company,
    required String position,
    required String status,
    String? interviewDate,
    String? notes,
  }) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      final application = JobApplicationEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        company: company,
        position: position,
        status: status,
        applicationDate: app_date_utils.DateUtils.formatDateISO(DateTime.now()),
        interviewDate: interviewDate,
        notes: notes,
      );

      await createJobApplicationUseCase(application);
      _jobApplications.add(application);

      // Update statistics
      _applicationStats[status] = (_applicationStats[status] ?? 0) + 1;

      Get.snackbar(
        'Success',
        'Job application created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to create job application: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to create job application',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Update an existing job application
  Future<void> updateJobApplication(JobApplicationEntity application) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await updateJobApplicationUseCase(application);
      
      // Update local list
      final index = _jobApplications.indexWhere((app) => app.id == application.id);
      if (index != -1) {
        _jobApplications[index] = application;
      }

      // Refresh statistics
      final stats = await getJobApplicationStatsUseCase();
      _applicationStats.value = stats;

      Get.snackbar(
        'Success',
        'Job application updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to update job application: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to update job application',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Delete a job application
  Future<void> deleteJobApplication(String id) async {
    try {
      _isLoading.value = true;
      _error.value = null;

      await deleteJobApplicationUseCase(id);
      _jobApplications.removeWhere((application) => application.id == id);

      // Refresh statistics
      final stats = await getJobApplicationStatsUseCase();
      _applicationStats.value = stats;

      Get.snackbar(
        'Success',
        'Job application deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      _error.value = 'Failed to delete job application: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Failed to delete job application',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Get job applications by status
  List<JobApplicationEntity> getJobApplicationsByStatus(String status) {
    return jobApplications.where((application) => application.status == status).toList();
  }

  /// Set selected status
  void setSelectedStatus(String status) {
    _selectedStatus.value = status;
  }

  /// Set selected application
  void setSelectedApplication(JobApplicationEntity? application) {
    _selectedApplication.value = application;
  }

  /// Update application status
  Future<void> updateApplicationStatus(String id, String status) async {
    final application = jobApplications.firstWhereOrNull((app) => app.id == id);
    if (application != null) {
      final updatedApplication = application.copyWith(status: status);
      await updateJobApplication(updatedApplication);
    }
  }

  /// Update interview date
  Future<void> updateInterviewDate(String id, String interviewDate) async {
    final application = jobApplications.firstWhereOrNull((app) => app.id == id);
    if (application != null) {
      final updatedApplication = application.copyWith(interviewDate: interviewDate);
      await updateJobApplication(updatedApplication);
    }
  }

  /// Get status color
  String getStatusColor(String status) {
    return statusColors[status] ?? '#3A9B9F';
  }

  /// Refresh job applications data
  @override
  Future<void> refresh() async {
    await loadJobApplications();
  }

  /// Clear error message
  void clearError() {
    _error.value = null;
  }
}