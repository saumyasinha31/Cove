import 'package:get/get.dart';
import '../../features/calendar/domain/repositories/calendar_repository.dart';
import '../../features/calendar/domain/usecases/get_day_entries_usecase.dart';
import '../../features/calendar/domain/usecases/get_day_entry_usecase.dart';
import '../../features/calendar/data/datasources/calendar_local_datasource.dart';
import '../../features/calendar/data/repositories/calendar_repository_impl.dart';
import '../../features/calendar/presentation/controllers/calendar_controller.dart';
import '../storage/storage_interface.dart';

/// Calendar feature binding for dependency injection
class CalendarBinding extends Bindings {
  @override
  void dependencies() {
    // Data layer
    Get.lazyPut<CalendarLocalDataSource>(
      () => CalendarLocalDataSource(Get.find<StorageInterface>()),
    );
    
    Get.lazyPut<CalendarRepository>(
      () => CalendarRepositoryImpl(Get.find<CalendarLocalDataSource>()),
    );
    
    // Domain layer
    Get.lazyPut<GetDayEntriesUseCase>(
      () => GetDayEntriesUseCase(Get.find<CalendarRepository>()),
    );
    
    Get.lazyPut<GetDayEntryUseCase>(
      () => GetDayEntryUseCase(Get.find<CalendarRepository>()),
    );
    
    // Presentation layer
    Get.lazyPut<CalendarController>(
      () => CalendarController(
        getDayEntriesUseCase: Get.find<GetDayEntriesUseCase>(),
        getDayEntryUseCase: Get.find<GetDayEntryUseCase>(),
      ),
    );
  }
}