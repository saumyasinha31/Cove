import '../../domain/entities/development_activity_entity.dart';
import '../../domain/repositories/development_repository.dart';
import '../datasources/development_local_datasource.dart';
import '../models/development_activity_model.dart';

class DevelopmentRepositoryImpl implements DevelopmentRepository {
  final DevelopmentLocalDataSource localDataSource;

  const DevelopmentRepositoryImpl(this.localDataSource);

  @override
  Future<void> createActivity(DevelopmentActivityEntity activity) async {
    final activityModel = DevelopmentActivityModel.fromEntity(activity);
    await localDataSource.saveActivity(activityModel);
  }

  @override
  Future<List<DevelopmentActivityEntity>> getAllActivities() async {
    final activityModels = await localDataSource.getAllActivities();
    return activityModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<DevelopmentActivityEntity?> getActivityById(String id) async {
    final activityModel = await localDataSource.getActivityById(id);
    return activityModel?.toEntity();
  }

  @override
  Future<void> updateActivity(DevelopmentActivityEntity activity) async {
    final activityModel = DevelopmentActivityModel.fromEntity(activity);
    await localDataSource.saveActivity(activityModel);
  }

  @override
  Future<void> deleteActivity(String id) async {
    await localDataSource.deleteActivity(id);
  }

  @override
  Future<List<DevelopmentActivityEntity>> getActivitiesByCategory(String category) async {
    final activityModels = await localDataSource.getActivitiesByCategory(category);
    return activityModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Map<String, List<DevelopmentActivityEntity>>> getActivitiesGroupedByCategory() async {
    final groupedModels = await localDataSource.getActivitiesGroupedByCategory();
    final groupedEntities = <String, List<DevelopmentActivityEntity>>{};
    
    for (final entry in groupedModels.entries) {
      groupedEntities[entry.key] = entry.value.map((model) => model.toEntity()).toList();
    }
    
    return groupedEntities;
  }

  @override
  Future<Map<String, double>> getProgressByCategory() async {
    return await localDataSource.getProgressByCategory();
  }

  @override
  Future<Map<String, int>> getActivityCountByCategory() async {
    return await localDataSource.getActivityCountByCategory();
  }

  @override
  Future<Map<String, int>> getActivityCountByStatus() async {
    return await localDataSource.getActivityCountByStatus();
  }

  @override
  Future<int> getTotalHoursSpent() async {
    return await localDataSource.getTotalHoursSpent();
  }

  @override
  Future<Map<String, int>> getHoursSpentByCategory() async {
    return await localDataSource.getHoursSpentByCategory();
  }
}