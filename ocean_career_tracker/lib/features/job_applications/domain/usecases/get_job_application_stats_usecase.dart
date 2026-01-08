import '../repositories/job_application_repository.dart';

class GetJobApplicationStatsUseCase {
  final JobApplicationRepository repository;

  const GetJobApplicationStatsUseCase(this.repository);

  Future<Map<String, int>> call() async {
    return await repository.getJobApplicationCountByStatus();
  }
}