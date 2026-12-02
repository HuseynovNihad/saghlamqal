import 'package:dio/dio.dart';

import '../../../../core/network/endpoints.dart';
import '../../../../core/network/network_manager.dart';
import '../models/activity_daily_request_model.dart';
import '../models/activity_model.dart';
import '../models/step_goal_model.dart';
import 'activity_remote_data_source.dart';

class ActivityRemoteDataSourceImpl implements ActivityRemoteDataSource {
  final NetworkManager networkManager;
  const ActivityRemoteDataSourceImpl({required this.networkManager});

  Map<String, dynamic> _parseMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    throw const FormatException('Invalid activity API response format');
  }

  String _formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  @override
  Future<ActivityModel> syncDailyActivity(ActivityDailyRequestModel request) async {
    final response = await networkManager.put(
      Endpoints.syncDailyActivity, data: request.toJson(),
    );
    return ActivityModel.fromJson(_parseMap(response.data));
  }

  @override
  Future<ActivityModel?> getTodayActivity() async {
    try {
      final response = await networkManager.get(Endpoints.getTodayActivity);
      if (response.statusCode == 404 ||
          response.statusCode == 204 || response.data == null) {
        return null;
      }
      return ActivityModel.fromJson(_parseMap(response.data));
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  @override
  Future<List<ActivityModel>> getActivityHistory({
    required DateTime from, required DateTime to,
  }) async {
    if (from.isAfter(to)) {
      throw ArgumentError('Start date cannot be after end date');
    }
    final response = await networkManager.get(
      Endpoints.getActivityHistory,
      queryParameters: {'from': _formatDate(from), 'to': _formatDate(to)},
    );
    final data = response.data;
    if (data is! List) {
      throw const FormatException('Invalid activity history response');
    }
    return data.map((e) => ActivityModel.fromJson(_parseMap(e))).toList();
  }

  @override
  Future<StepGoalModel> getStepGoal() async {
    final response = await networkManager.get(Endpoints.getStepGoal);
    return StepGoalModel.fromJson(_parseMap(response.data));
  }

  @override
  Future<StepGoalModel> updateStepGoal({required int stepGoal}) async {
    if (stepGoal <= 0) {
      throw ArgumentError.value(stepGoal, 'stepGoal', 'Must be positive');
    }
    final response = await networkManager.patch(
      Endpoints.updateStepGoal, data: {'stepGoal': stepGoal},
    );
    return StepGoalModel.fromJson(_parseMap(response.data));
  }
}
