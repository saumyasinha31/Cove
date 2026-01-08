import '../entities/job_application_entity.dart';
import '../repositories/job_application_repository.dart';

class GetJobApplicationByIdUseCase {
  final JobApplicationRepository repository;

  const GetJobApplicationByIdUseCase(this.repository);

  Future<JobApplicationEntity?> call(String id) async {
    return await repository.getJobApplicationById(id);
  }
}