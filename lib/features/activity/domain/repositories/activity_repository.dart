import '../entities/activity_entity.dart';
import '../entities/step_goal_entity.dart';

abstract class ActivityRepository {
  // ======================================================
  // SYNC DAILY ACTIVITY
  // ======================================================

  Future<ActivityEntity> syncDailyActivity({
    required DateTime date,
    required int steps,
    required double distanceMeters,
    required double activeCalories,
    required String source,
  });

  // ======================================================
  // GET TODAY ACTIVITY
  // ======================================================

  Future<ActivityEntity?> getTodayActivity();

  // ======================================================
  // GET ACTIVITY HISTORY
  // ======================================================

  Future<List<ActivityEntity>> getActivityHistory({
    required DateTime from,
    required DateTime to,
  });

  // ======================================================
  // GET STEP GOAL
  // ======================================================

  Future<StepGoalEntity> getStepGoal();

  // ======================================================
  // UPDATE STEP GOAL
  // ======================================================

  Future<StepGoalEntity> updateStepGoal({required int stepGoal});
}
