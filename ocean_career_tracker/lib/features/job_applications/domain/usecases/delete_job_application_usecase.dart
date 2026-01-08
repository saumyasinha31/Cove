import '../repositories/job_application_repository.dart';

class DeleteJobApplicationUseCase {
  final JobApplicationRepository repository;

  const DeleteJobApplicationUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteJobApplication(id);
  }
}