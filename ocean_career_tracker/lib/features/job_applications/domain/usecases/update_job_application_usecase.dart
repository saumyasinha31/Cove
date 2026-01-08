import '../entities/job_application_entity.dart';
import '../repositories/job_application_repository.dart';

class UpdateJobApplicationUseCase {
  final JobApplicationRepository repository;

  const UpdateJobApplicationUseCase(this.repository);

  Future<void> call(JobApplicationEntity application) async {
    await repository.updateJobApplication(application);
  }
}