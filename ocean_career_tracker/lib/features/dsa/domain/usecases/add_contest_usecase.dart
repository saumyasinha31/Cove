import '../entities/contest_entity.dart';
import '../repositories/dsa_repository.dart';

class AddContestUseCase {
  final DSARepository repository;

  const AddContestUseCase(this.repository);

  Future<void> call(ContestEntity contest) async {
    await repository.addContest(contest);
  }
}