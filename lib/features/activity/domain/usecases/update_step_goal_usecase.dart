import '../entities/step_goal_entity.dart';
import '../repositories/activity_repository.dart';

class UpdateStepGoalUseCase {
  final ActivityRepository repository;

  const UpdateStepGoalUseCase(this.repository);

  Future<StepGoalEntity> call({required int stepGoal}) {
    if (stepGoal <= 0) {
      throw ArgumentError.value(
        stepGoal,
        'stepGoal',
        'Step goal must be greater than zero',
      );
    }

    return repository.updateStepGoal(stepGoal: stepGoal);
  }
}
