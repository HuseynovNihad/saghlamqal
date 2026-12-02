import '../../domain/entities/step_goal_entity.dart';
import '../models/step_goal_model.dart';

extension StepGoalMapper on StepGoalModel {
  StepGoalEntity toEntity() {
    return StepGoalEntity(
      recommendedStepGoal: recommendedStepGoal,
      customStepGoal: customStepGoal,
      effectiveStepGoal: effectiveStepGoal,
    );
  }
}
