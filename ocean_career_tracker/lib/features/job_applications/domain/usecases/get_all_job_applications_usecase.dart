import '../entities/job_application_entity.dart';
import '../repositories/job_application_repository.dart';

class GetAllJobApplicationsUseCase {
  final JobApplicationRepository repository;

  const GetAllJobApplicationsUseCase(this.repository);

  Future<List<JobApplicationEntity>> call() async {
    return await repository.getAllJobApplications();
  }
}