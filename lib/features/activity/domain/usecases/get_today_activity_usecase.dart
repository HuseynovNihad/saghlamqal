import '../entities/activity_entity.dart';
import '../repositories/activity_repository.dart';

class GetTodayActivityUseCase {
  final ActivityRepository repository;

  const GetTodayActivityUseCase(this.repository);

  Future<ActivityEntity?> call() {
    return repository.getTodayActivity();
  }
}
