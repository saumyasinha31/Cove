import '../repositories/resource_repository.dart';

class DeleteResourceUseCase {
  final ResourceRepository repository;

  const DeleteResourceUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteResource(id);
  }
}