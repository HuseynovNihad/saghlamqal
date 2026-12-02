import '../entities/step_goal_entity.dart';
import '../repositories/activity_repository.dart';

class UpdateStepGoalUseCase {
  final ActivityRepository repository;

  const UpdateStepGoalUseCase(this.repository);

  Future<StepGoalEntity> call({required int stepGoal}) {
    if (stepGoal < 1000 || stepGoal > 50000) {
      throw ArgumentError.value(
        stepGoal,
        'stepGoal',
        'Step goal must be between 1000 and 50000',
      );
    }

    return repository.updateStepGoal(stepGoal: stepGoal);
  }
}
