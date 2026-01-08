import '../entities/problem_entity.dart';
import '../repositories/dsa_repository.dart';

class AddProblemUseCase {
  final DSARepository repository;

  const AddProblemUseCase(this.repository);

  Future<void> call(ProblemEntity problem) async {
    await repository.addProblem(problem);
  }
}