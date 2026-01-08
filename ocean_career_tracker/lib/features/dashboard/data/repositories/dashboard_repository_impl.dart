import '../../domain/entities/dashboard_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_local_datasource.dart';
import '../models/dashboard_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardLocalDataSource localDataSource;

  const DashboardRepositoryImpl(this.localDataSource);

  @override
  Future<DashboardEntity?> getDashboardData(String date) async {
    final model = await localDataSource.getDashboardData(date);
    return model?.toEntity();
  }

  @override
  Future<void> updateProgress(
    String date, 
    String categoryName, 
    int completed, 
    int total,
  ) async {
    await localDataSource.updateProgress(date, categoryName, completed, total);
  }

  @override
  Future<void> saveDashboardData(DashboardEntity dashboardEntity) async {
    final model = DashboardModel.fromEntity(dashboardEntity);
    await localDataSource.saveDashboardData(model);
  }

  @override
  Future<List<String>> getAvailableDates() async {
    return await localDataSource.getAvailableDates();
  }
}