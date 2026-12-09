import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/network/endpoints.dart';
import '../../../../core/network/network_manager.dart';
import '../models/activity_daily_request_model.dart';
import '../models/activity_model.dart';
import '../models/step_goal_model.dart';
import 'activity_remote_data_source.dart';

class ActivityRemoteDataSourceImpl implements ActivityRemoteDataSource {
  final NetworkManager networkManager;

  const ActivityRemoteDataSourceImpl({required this.networkManager});

  String get _source {
    if (!kIsWeb && Platform.isIOS) {
      return 'apple_health';
    }

    if (!kIsWeb && Platform.isAndroid) {
      return 'health_connect';
    }

    throw UnsupportedError('Activity platform is not supported');
  }

  Map<String, dynamic> _parseMap(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    }

    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    throw const FormatException('Invalid activity API response format');
  }

  String _formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  ActivityModel _parseActivity(dynamic data) {
    final activity = ActivityModel.fromJson(_parseMap(data));

    if (activity.source != _source) {
      throw FormatException(
        'Activity source mismatch: '
        'expected $_source, received ${activity.source}',
      );
    }

    return activity;
  }

  @override
  Future<ActivityModel> syncDailyActivity(
    ActivityDailyRequestModel request,
  ) async {
    if (request.source != _source) {
      throw ArgumentError.value(
        request.source,
        'source',
        'Activity source does not match current platform',
      );
    }

    final response = await networkManager.put(
      Endpoints.syncDailyActivity,
      data: request.toJson(),
    );

    return _parseActivity(response.data);
  }

  @override
  Future<ActivityModel?> getTodayActivity() async {
    try {
      final response = await networkManager.get(
        Endpoints.getTodayActivity,
        queryParameters: {
          'date': _formatDate(DateTime.now()),
          'source': _source,
        },
      );

      if (response.statusCode == 404 ||
          response.statusCode == 204 ||
          response.data == null) {
        return null;
      }

      return _parseActivity(response.data);
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        return null;
      }

      rethrow;
    }
  }

  @override
  Future<List<ActivityModel>> getActivityHistory({
    required DateTime from,
    required DateTime to,
  }) async {
    final fromDay = DateTime(from.year, from.month, from.day);
    final toDay = DateTime(to.year, to.month, to.day);

    if (fromDay.isAfter(toDay)) {
      throw ArgumentError('Start date cannot be after end date');
    }

    final response = await networkManager.get(
      Endpoints.getActivityHistory,
      queryParameters: {
        'from': _formatDate(fromDay),
        'to': _formatDate(toDay),
        'source': _source,
      },
    );

    final data = response.data;

    if (data is! List) {
      throw const FormatException('Invalid activity history response');
    }

    return data.map(_parseActivity).toList();
  }

  @override
  Future<StepGoalModel> getStepGoal() async {
    final response = await networkManager.get(Endpoints.getStepGoal);

    return StepGoalModel.fromJson(_parseMap(response.data));
  }

  @override
  Future<StepGoalModel> updateStepGoal({required int stepGoal}) async {
    if (stepGoal < 1000 || stepGoal > 50000) {
      throw RangeError.range(stepGoal, 1000, 50000, 'stepGoal');
    }

    final response = await networkManager.patch(
      Endpoints.updateStepGoal,
      data: {'stepGoal': stepGoal},
    );

    return StepGoalModel.fromJson(_parseMap(response.data));
  }
}
