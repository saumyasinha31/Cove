import '../entities/job_application_entity.dart';
import '../repositories/job_application_repository.dart';

class GetJobApplicationsByStatusUseCase {
  final JobApplicationRepository repository;

  const GetJobApplicationsByStatusUseCase(this.repository);

  Future<List<JobApplicationEntity>> call(String status) async {
    return await repository.getJobApplicationsByStatus(status);
  }
}