import '../entities/job_application_entity.dart';

abstract class JobApplicationRepository {
  // Job Application CRUD operations
  Future<void> createJobApplication(JobApplicationEntity application);
  Future<List<JobApplicationEntity>> getAllJobApplications();
  Future<JobApplicationEntity?> getJobApplicationById(String id);
  Future<void> updateJobApplication(JobApplicationEntity application);
  Future<void> deleteJobApplication(String id);

  // Job Application filtering and statistics
  Future<List<JobApplicationEntity>> getJobApplicationsByStatus(String status);
  Future<Map<String, int>> getJobApplicationCountByStatus();
  Future<List<JobApplicationEntity>> getJobApplicationsByCompany(String company);
}