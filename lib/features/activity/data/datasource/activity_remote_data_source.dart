import '../models/activity_daily_request_model.dart';
import '../models/activity_model.dart';
import '../models/step_goal_model.dart';

abstract class ActivityRemoteDataSource {
  Future<ActivityModel> syncDailyActivity(ActivityDailyRequestModel request);

  Future<ActivityModel?> getTodayActivity();

  Future<List<ActivityModel>> getActivityHistory({
    required DateTime from,
    required DateTime to,
  });

  Future<StepGoalModel> getStepGoal();

  Future<StepGoalModel> updateStepGoal({required int stepGoal});
}
