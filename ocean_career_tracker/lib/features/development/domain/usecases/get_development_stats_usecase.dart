import '../repositories/development_repository.dart';

class GetDevelopmentStatsUseCase {
  final DevelopmentRepository repository;

  const GetDevelopmentStatsUseCase(this.repository);

  Future<Map<String, dynamic>> call() async {
    final activityCountByCategory = await repository.getActivityCountByCategory();
    final activityCountByStatus = await repository.getActivityCountByStatus();
    final hoursSpentByCategory = await repository.getHoursSpentByCategory();
    final totalHoursSpent = await repository.getTotalHoursSpent();

    return {
      'activityCountByCategory': activityCountByCategory,
      'activityCountByStatus': activityCountByStatus,
      'hoursSpentByCategory': hoursSpentByCategory,
      'totalHoursSpent': totalHoursSpent,
    };
  }
}