import '../entities/day_entry_entity.dart';
import '../repositories/calendar_repository.dart';

class GetDayEntriesUseCase {
  final CalendarRepository repository;

  const GetDayEntriesUseCase(this.repository);

  Future<List<DayEntryEntity>> call(String startDate, String endDate) async {
    return await repository.getDayEntries(startDate, endDate);
  }
}