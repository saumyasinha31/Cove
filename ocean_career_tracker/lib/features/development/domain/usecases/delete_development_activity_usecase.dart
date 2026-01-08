import '../repositories/development_repository.dart';

class DeleteDevelopmentActivityUseCase {
  final DevelopmentRepository repository;

  const DeleteDevelopmentActivityUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteActivity(id);
  }
}