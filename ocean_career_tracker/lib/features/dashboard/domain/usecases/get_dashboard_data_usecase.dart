import '../entities/dashboard_entity.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardDataUseCase {
  final DashboardRepository repository;

  const GetDashboardDataUseCase(this.repository);

  Future<DashboardEntity?> call(String date) async {
    return await repository.getDashboardData(date);
  }
}