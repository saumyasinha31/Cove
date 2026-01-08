import '../repositories/dashboard_repository.dart';

class UpdateProgressUseCase {
  final DashboardRepository repository;

  const UpdateProgressUseCase(this.repository);

  Future<void> call({
    required String date,
    required String categoryName,
    required int completed,
    required int total,
  }) async {
    // Validate inputs
    if (completed < 0 || total < 0 || completed > total) {
      throw ArgumentError('Invalid progress values: completed=$completed, total=$total');
    }

    await repository.updateProgress(date, categoryName, completed, total);
  }
}