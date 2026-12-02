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

  @override
  Future<ActivityEntity> syncDailyActivity({
    required DateTime date,
    required int steps,
    required double? distanceMeters,
    required double? activeCalories,
    required String source,
    bool? isDistanceEstimated,
    bool? isCaloriesEstimated,
    bool? calorieEstimateUsesDefaultWeight,
  }) async {
    final request = ActivityDailyRequestModel(
      date: date,
      steps: steps,
      distanceMeters: distanceMeters,
      activeCalories: activeCalories,
      source: source,
      isDistanceEstimated: isDistanceEstimated,
      isCaloriesEstimated: isCaloriesEstimated,
      calorieEstimateUsesDefaultWeight: calorieEstimateUsesDefaultWeight,
    );

    final response = await remoteDataSource.syncDailyActivity(request);

    return response.toEntity();
  }

  @override
  Future<ActivityEntity?> getTodayActivity() async {
    final response = await remoteDataSource.getTodayActivity();

    return response?.toEntity();
  }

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

  @override
  Future<StepGoalEntity> getStepGoal() async {
    final response = await remoteDataSource.getStepGoal();

    return response.toEntity();
  }

  @override
  Future<StepGoalEntity> updateStepGoal({required int stepGoal}) async {
    final response = await remoteDataSource.updateStepGoal(stepGoal: stepGoal);

    return response.toEntity();
  }
}
