import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:health/health.dart';

import '../../../../core/storage/activity_storage.dart';
import 'activity_health_data_source.dart';
import 'activity_calorie_estimator.dart';

class ActivityHealthDataSourceImpl implements ActivityHealthDataSource {
  ActivityHealthDataSourceImpl({
    required ActivityStorage activityStorage,
    Health? health,
    Future<double?> Function()? weightKgProvider,
    ActivityCalorieEstimator calorieEstimator =
        const ActivityCalorieEstimator(),
  }) : _activityStorage = activityStorage,
       _health = health ?? Health(),
       _weightKgProvider = weightKgProvider,
       _calorieEstimator = calorieEstimator;

  final Health _health;
  final ActivityStorage _activityStorage;

  Future<void>? _configurationFuture;

  final Future<double?> Function()? _weightKgProvider;
  final ActivityCalorieEstimator _calorieEstimator;

  static const List<HealthDataAccess> _permissions = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

  bool get _isSupportedPlatform =>
      !kIsWeb && (Platform.isIOS || Platform.isAndroid);

  HealthDataType get _distanceType {
    if (Platform.isIOS) {
      return HealthDataType.DISTANCE_WALKING_RUNNING;
    }

    if (Platform.isAndroid) {
      return HealthDataType.DISTANCE_DELTA;
    }

    throw UnsupportedError('Distance type is not supported');
  }

  List<HealthDataType> get _types => [
    HealthDataType.STEPS,
    _distanceType,
    HealthDataType.ACTIVE_ENERGY_BURNED,
  ];

  String get _source {
    if (Platform.isIOS) {
      return 'apple_health';
    }

    if (Platform.isAndroid) {
      return 'health_connect';
    }

    throw UnsupportedError('Health platform is not supported');
  }

  Future<void> _configure() {
    if (!_isSupportedPlatform) {
      throw UnsupportedError('Health is only supported on Android and iOS');
    }

    return _configurationFuture ??= _configureHealth();
  }

  Future<void> _configureHealth() async {
    try {
      await _health.configure();
    } catch (_) {
      _configurationFuture = null;
      rethrow;
    }
  }

  @override
  Future<bool> isAvailable() async {
    if (!_isSupportedPlatform) {
      return false;
    }

    try {
      await _configure();

      if (Platform.isIOS) {
        return true;
      }

      return await _health.isHealthConnectAvailable();
    } catch (error, stackTrace) {
      debugPrint('[ActivityHealth] Availability error: $error');

      debugPrintStack(stackTrace: stackTrace);

      return false;
    }
  }

  Future<bool> _hasPermission(HealthDataType type) async {
    final result = await _health.hasPermissions(
      [type],
      permissions: [HealthDataAccess.READ],
    );

    return result == true;
  }

  @override
  Future<bool> hasPermissions() async {
    if (!await isAvailable()) {
      return false;
    }

    if (Platform.isIOS) {
      return _activityStorage.hasRequestedIOSHealthAuthorization();
    }

    try {
      final granted = await _hasPermission(HealthDataType.STEPS);
      if (!granted) {
        debugPrint('[ActivityHealth] Missing steps permission');
      }
      return granted;
    } catch (error, stackTrace) {
      debugPrint('[ActivityHealth] Permission check error: $error');

      debugPrintStack(stackTrace: stackTrace);

      return false;
    }
  }

  @override
  Future<bool> requestPermissions() async {
    if (!await isAvailable()) {
      return false;
    }

    try {
      debugPrint('[ActivityHealth] Requesting permissions...');

      final requested = await _health.requestAuthorization(
        _types,
        permissions: _permissions,
      );

      debugPrint('[ActivityHealth] Authorization result: $requested');

      if (Platform.isIOS) {
        if (requested) {
          await _activityStorage.markIOSHealthAuthorizationRequested();
        }

        return requested;
      }

      return await hasPermissions();
    } catch (error, stackTrace) {
      debugPrint('[ActivityHealth] Authorization error: $error');

      debugPrintStack(stackTrace: stackTrace);

      return false;
    }
  }

  @override
  Future<ActivityHealthSnapshot> getTodayActivity() {
    return getActivityForDate(DateTime.now());
  }

  @override
  Future<ActivityHealthSnapshot> getActivityForDate(DateTime date) async {
    if (!await isAvailable()) {
      throw StateError('Health platform is unavailable');
    }

    final now = DateTime.now();

    final localDate = date.toLocal();
    final start = DateTime(localDate.year, localDate.month, localDate.day);

    final today = DateTime(now.year, now.month, now.day);

    if (start.isAfter(today)) {
      throw ArgumentError('Cannot read activity for a future date');
    }

    final nextDay = DateTime(start.year, start.month, start.day + 1);

    final end = start == today ? now : nextDay;

    if (Platform.isAndroid) {
      final granted = await _hasPermission(HealthDataType.STEPS);

      if (!granted) {
        throw StateError('Steps permission is required');
      }
    }

    final int? stepsResult = await _health.getTotalStepsInInterval(start, end);

    if (stepsResult == null) {
      throw StateError('Could not read step count from Health');
    }

    if (stepsResult < 0) {
      throw StateError('Invalid step count received');
    }

    final double? healthDistance = await _readTotal(_distanceType, start, end);

    final bool isDistanceEstimated = healthDistance == null;

    final double distance =
        healthDistance ?? _calorieEstimator.estimateDistanceMeters(stepsResult);

    final double? healthCalories = await _readTotal(
      HealthDataType.ACTIVE_ENERGY_BURNED,
      start,
      end,
    );

    ActivityCalorieEstimate? estimate;
    if (healthCalories == null && stepsResult > 0) {
      estimate = _calorieEstimator.estimate(
        steps: stepsResult,
        distanceMeters: distance,
        weightKg: await _readWeightKg(),
      );
    }
    final calories = healthCalories ?? estimate?.calories;

    final snapshot = ActivityHealthSnapshot(
      date: start,
      steps: stepsResult,
      distanceMeters: distance,
      activeCalories: calories,
      source: _source,
      isDistanceEstimated: isDistanceEstimated,
      isCaloriesEstimated: estimate != null,
      calorieEstimateUsesDefaultWeight: estimate?.usesDefaultWeight ?? false,
    );

    if (kDebugMode) {
      debugPrint('[ActivityHealth] ========================');

      debugPrint('[ActivityHealth] Date: ${snapshot.date}');

      debugPrint('[ActivityHealth] Steps: ${snapshot.steps}');

      debugPrint('[ActivityHealth] Health distance: $healthDistance');

      debugPrint('[ActivityHealth] Distance: ${snapshot.distanceMeters}');

      debugPrint(
        '[ActivityHealth] Distance estimated: '
        '${snapshot.isDistanceEstimated}',
      );

      debugPrint('[ActivityHealth] Health calories: $healthCalories');
      debugPrint('[ActivityHealth] Calories: ${snapshot.activeCalories}');
      debugPrint(
        '[ActivityHealth] Calories estimated: ${snapshot.isCaloriesEstimated}',
      );
      debugPrint(
        '[ActivityHealth] Default weight used: ${snapshot.calorieEstimateUsesDefaultWeight}',
      );

      debugPrint('[ActivityHealth] Source: ${snapshot.source}');

      debugPrint('[ActivityHealth] Can sync: ${snapshot.canSync}');

      debugPrint('[ActivityHealth] ========================');
    }

    return snapshot;
  }

  Future<double?> _readWeightKg() async {
    try {
      return await _weightKgProvider?.call();
    } catch (error) {
      if (kDebugMode) {
        debugPrint('[ActivityHealth] Profile weight unavailable: $error');
      }
      return null;
    }
  }

  Future<double?> _readTotal(
    HealthDataType type,
    DateTime start,
    DateTime end,
  ) async {
    try {
      if (Platform.isAndroid) {
        final granted = await _hasPermission(type);

        if (!granted) {
          debugPrint('[ActivityHealth] Permission missing: $type');

          return null;
        }
      }

      final durationSeconds = end.difference(start).inSeconds;

      if (durationSeconds <= 0) {
        return null;
      }

      final points = await _health.getHealthIntervalDataFromTypes(
        types: [type],
        startDate: start,
        endDate: end,
        interval: durationSeconds,
      );

      if (points.isEmpty) {
        return null;
      }

      double total = 0;
      bool hasNumericValue = false;

      for (final point in points) {
        if (point.type != type) {
          continue;
        }

        final value = point.value;

        if (value is! NumericHealthValue) {
          continue;
        }

        final numericValue = value.numericValue.toDouble();

        if (!numericValue.isFinite || numericValue < 0) {
          continue;
        }

        total += numericValue;
        hasNumericValue = true;
      }

      if (!hasNumericValue) {
        return null;
      }

      if (!total.isFinite || total < 0) {
        return null;
      }

      if (total == 0) {
        final raw = await _health.getHealthDataFromTypes(
          types: [type],
          startTime: start,
          endTime: end,
        );
        bool hasZero = false;
        for (final point in raw) {
          if (point.type != type) continue;
          final value = point.value;
          if (value is! NumericHealthValue) continue;
          final numeric = value.numericValue.toDouble();
          if (!numeric.isFinite || numeric < 0) continue;
          if (numeric > 0) {
            debugPrint(
              '[ActivityHealth] Zero aggregate conflicts with raw records: $type',
            );
            return null;
          }
          hasZero = true;
        }
        if (!hasZero) {
          debugPrint('[ActivityHealth] No numeric records for $type');
          return null;
        }
      }

      return total;
    } catch (error, stackTrace) {
      debugPrint('[ActivityHealth] Failed to read $type: $error');

      debugPrintStack(stackTrace: stackTrace);

      return null;
    }
  }
}
