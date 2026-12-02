import '../entities/activity_entity.dart';
import '../entities/step_goal_entity.dart';

abstract class ActivityRepository {
  Future<ActivityEntity> syncDailyActivity({
    required DateTime date,
    required int steps,
    required double? distanceMeters,
    required double? activeCalories,
    required String source,
    bool? isDistanceEstimated,
    bool? isCaloriesEstimated,
    bool? calorieEstimateUsesDefaultWeight,
  });

  Future<ActivityEntity?> getTodayActivity();

  Future<List<ActivityEntity>> getActivityHistory({
    required DateTime from,
    required DateTime to,
  });

  Future<StepGoalEntity> getStepGoal();

  Future<StepGoalEntity> updateStepGoal({required int stepGoal});
}
