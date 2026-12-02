import '../../domain/entities/activity_entity.dart';
import '../../domain/entities/step_goal_entity.dart';
import '../../domain/repositories/activity_repository.dart';

import '../datasource/activity_remote_data_source.dart';
import '../mappers/activity_mapper.dart';
import '../mappers/step_goal_mapper.dart';
import '../models/activity_daily_request_model.dart';

class ActivityRepositoryImpl implements ActivityRepository {
  final ActivityRemoteDataSource remoteDataSource;

  const ActivityRepositoryImpl({required this.remoteDataSource});

  // ======================================================
  // SYNC DAILY ACTIVITY
  // ======================================================

  @override
  Future<ActivityEntity> syncDailyActivity({
    required DateTime date,
    required int steps,
    required double distanceMeters,
    required double activeCalories,
    required String source,
  }) async {
    final request = ActivityDailyRequestModel(
      date: date,
      steps: steps,
      distanceMeters: distanceMeters,
      activeCalories: activeCalories,
      source: source,
    );

    final response = await remoteDataSource.syncDailyActivity(request);

    return response.toEntity();
  }

  // ======================================================
  // GET TODAY ACTIVITY
  // ======================================================

  @override
  Future<ActivityEntity?> getTodayActivity() async {
    final response = await remoteDataSource.getTodayActivity();

    return response?.toEntity();
  }

  // ======================================================
  // GET ACTIVITY HISTORY
  // ======================================================

  @override
  Future<List<ActivityEntity>> getActivityHistory({
    required DateTime from,
    required DateTime to,
  }) async {
    final response = await remoteDataSource.getActivityHistory(
      from: from,
      to: to,
    );

    return response.map((model) => model.toEntity()).toList();
  }

  // ======================================================
  // GET STEP GOAL
  // ======================================================

  @override
  Future<StepGoalEntity> getStepGoal() async {
    final response = await remoteDataSource.getStepGoal();

    return response.toEntity();
  }

  // ======================================================
  // UPDATE STEP GOAL
  // ======================================================

  @override
  Future<StepGoalEntity> updateStepGoal({required int stepGoal}) async {
    final response = await remoteDataSource.updateStepGoal(stepGoal: stepGoal);

    return response.toEntity();
  }
}
