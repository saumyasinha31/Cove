import '../repositories/development_repository.dart';

class GetDevelopmentProgressUseCase {
  final DevelopmentRepository repository;

  const GetDevelopmentProgressUseCase(this.repository);

  Future<Map<String, double>> call() async {
    return await repository.getProgressByCategory();
  }
}