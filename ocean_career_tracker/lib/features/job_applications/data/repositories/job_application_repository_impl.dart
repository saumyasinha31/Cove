import '../../domain/entities/job_application_entity.dart';
import '../../domain/repositories/job_application_repository.dart';
import '../datasources/job_application_local_datasource.dart';
import '../models/job_application_model.dart';

class JobApplicationRepositoryImpl implements JobApplicationRepository {
  final JobApplicationLocalDataSource localDataSource;

  const JobApplicationRepositoryImpl(this.localDataSource);

  @override
  Future<void> createJobApplication(JobApplicationEntity application) async {
    final applicationModel = JobApplicationModel.fromEntity(application);
    await localDataSource.saveJobApplication(applicationModel);
  }

  @override
  Future<List<JobApplicationEntity>> getAllJobApplications() async {
    final applicationModels = await localDataSource.getAllJobApplications();
    return applicationModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<JobApplicationEntity?> getJobApplicationById(String id) async {
    final applicationModel = await localDataSource.getJobApplicationById(id);
    return applicationModel?.toEntity();
  }

  @override
  Future<void> updateJobApplication(JobApplicationEntity application) async {
    final applicationModel = JobApplicationModel.fromEntity(application);
    await localDataSource.saveJobApplication(applicationModel);
  }

  @override
  Future<void> deleteJobApplication(String id) async {
    await localDataSource.deleteJobApplication(id);
  }

  @override
  Future<List<JobApplicationEntity>> getJobApplicationsByStatus(String status) async {
    final applicationModels = await localDataSource.getJobApplicationsByStatus(status);
    return applicationModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Map<String, int>> getJobApplicationCountByStatus() async {
    return await localDataSource.getJobApplicationCountByStatus();
  }

  @override
  Future<List<JobApplicationEntity>> getJobApplicationsByCompany(String company) async {
    final applicationModels = await localDataSource.getJobApplicationsByCompany(company);
    return applicationModels.map((model) => model.toEntity()).toList();
  }
}