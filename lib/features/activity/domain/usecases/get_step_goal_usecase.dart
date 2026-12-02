import '../entities/step_goal_entity.dart';
import '../repositories/activity_repository.dart';

class GetStepGoalUseCase {
  final ActivityRepository repository;

  const GetStepGoalUseCase(this.repository);

  Future<StepGoalEntity> call() {
    return repository.getStepGoal();
  }
}
