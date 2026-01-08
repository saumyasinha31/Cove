import '../../domain/entities/day_entry_entity.dart';
import '../../domain/repositories/calendar_repository.dart';
import '../datasources/calendar_local_datasource.dart';
import '../models/day_entry_model.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarLocalDataSource localDataSource;

  const CalendarRepositoryImpl(this.localDataSource);

  @override
  Future<DayEntryEntity?> getDayEntry(String date) async {
    final model = await localDataSource.getDayEntry(date);
    return model?.toEntity();
  }

  @override
  Future<List<DayEntryEntity>> getDayEntries(String startDate, String endDate) async {
    final models = await localDataSource.getDayEntries(startDate, endDate);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> saveDayEntry(DayEntryEntity dayEntry) async {
    final model = DayEntryModel.fromEntity(dayEntry);
    await localDataSource.saveDayEntry(model);
  }

  @override
  Future<void> updateDayEntry(DayEntryEntity dayEntry) async {
    final model = DayEntryModel.fromEntity(dayEntry);
    await localDataSource.updateDayEntry(model);
  }

  @override
  Future<void> deleteDayEntry(String date) async {
    await localDataSource.deleteDayEntry(date);
  }

  @override
  Future<List<String>> getAvailableDates() async {
    return await localDataSource.getAvailableDates();
  }

  @override
  Future<void> addActivity(String date, String category, ActivityEntry activity) async {
    await localDataSource.addActivity(date, category, activity);
  }

  @override
  Future<void> updateActivity(String date, String category, ActivityEntry activity) async {
    await localDataSource.updateActivity(date, category, activity);
  }

  @override
  Future<void> removeActivity(String date, String category, String activityId) async {
    await localDataSource.removeActivity(date, category, activityId);
  }
}