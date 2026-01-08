import '../entities/day_entry_entity.dart';
import '../repositories/calendar_repository.dart';

class GetDayEntryUseCase {
  final CalendarRepository repository;

  const GetDayEntryUseCase(this.repository);

  Future<DayEntryEntity?> call(String date) async {
    return await repository.getDayEntry(date);
  }
}