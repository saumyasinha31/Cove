import '../../../../core/storage/storage_interface.dart';
import '../../../../core/storage/storage_keys.dart';
import '../models/job_application_model.dart';

class JobApplicationLocalDataSource {
  final StorageInterface storage;

  const JobApplicationLocalDataSource(this.storage);

  // Job Application CRUD operations
  Future<void> saveJobApplication(JobApplicationModel application) async {
    final applications = await getAllJobApplications();
    applications.removeWhere((app) => app.id == application.id);
    applications.add(application);
    
    final applicationsJson = applications.map((app) => app.toJson()).toList();
    await storage.write(StorageKeys.jobApplications, applicationsJson);
  }

  Future<List<JobApplicationModel>> getAllJobApplications() async {
    final applicationsJson = await storage.read<List<dynamic>>(StorageKeys.jobApplications);
    if (applicationsJson == null) return [];
    
    return applicationsJson
        .map((json) => JobApplicationModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<JobApplicationModel?> getJobApplicationById(String id) async {
    final applications = await getAllJobApplications();
    try {
      return applications.firstWhere((application) => application.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteJobApplication(String id) async {
    final applications = await getAllJobApplications();
    applications.removeWhere((app) => app.id == id);
    
    final applicationsJson = applications.map((app) => app.toJson()).toList();
    await storage.write(StorageKeys.jobApplications, applicationsJson);
  }

  // Job Application filtering and statistics
  Future<List<JobApplicationModel>> getJobApplicationsByStatus(String status) async {
    final allApplications = await getAllJobApplications();
    return allApplications.where((application) => application.status == status).toList();
  }

  Future<Map<String, int>> getJobApplicationCountByStatus() async {
    final applications = await getAllJobApplications();
    final stats = <String, int>{};
    
    for (final application in applications) {
      stats[application.status] = (stats[application.status] ?? 0) + 1;
    }
    
    return stats;
  }

  Future<List<JobApplicationModel>> getJobApplicationsByCompany(String company) async {
    final allApplications = await getAllJobApplications();
    return allApplications.where((application) => application.company.toLowerCase().contains(company.toLowerCase())).toList();
  }
}