import 'package:flutter/foundation.dart';

import '../../domain/entities/activity_entity.dart';
import '../../domain/usecases/sync_daily_activity_usecase.dart';
import '../datasource/activity_health_data_source.dart';

enum ActivitySyncStatus {
  success,
  unavailable,
  permissionRequired,
  incompleteData,
  failed,
}

class ActivitySyncResult {
  final ActivitySyncStatus status;
  final ActivityEntity? activity;
  final ActivityHealthSnapshot? snapshot;
  final Object? error;

  const ActivitySyncResult({
    required this.status,
    this.activity,
    this.snapshot,
    this.error,
  });

  bool get isSuccess => status == ActivitySyncStatus.success;
  bool get requiresPermission =>
      status == ActivitySyncStatus.permissionRequired;
  bool get isUnavailable => status == ActivitySyncStatus.unavailable;
  bool get hasIncompleteData => status == ActivitySyncStatus.incompleteData;
  bool get hasLocalActivity => activity?.isLocalOnly == true;
  bool get didSyncBackend => isSuccess && !hasLocalActivity;
}

class ActivitySyncService {
  final ActivityHealthDataSource healthDataSource;
  final SyncDailyActivityUseCase syncDailyActivityUseCase;

  ActivitySyncService({
    required this.healthDataSource,
    required this.syncDailyActivityUseCase,
  });

  Future<ActivitySyncResult>? _activeSync;

  Future<ActivitySyncResult> syncToday({bool requestPermission = false}) {
    if (_activeSync != null) return _activeSync!;
    final current = _performSync(requestPermission: requestPermission);
    _activeSync = current;
    return current.whenComplete(() => _activeSync = null);
  }

  Future<ActivitySyncResult> _performSync({
    required bool requestPermission,
  }) async {
    ActivityHealthSnapshot? snapshot;
    try {
      final available = await healthDataSource.isAvailable();
      debugPrint(
        '[ActivitySync] available=$available request=$requestPermission',
      );
      if (!available) {
        return const ActivitySyncResult(status: ActivitySyncStatus.unavailable);
      }

      final permitted = requestPermission
          ? await healthDataSource.requestPermissions()
          : await healthDataSource.hasPermissions();
      debugPrint('[ActivitySync] permissionCheck=$permitted');
      if (!permitted) {
        return const ActivitySyncResult(
          status: ActivitySyncStatus.permissionRequired,
        );
      }

      snapshot = await healthDataSource.getTodayActivity();
      debugPrint(
        '[ActivitySync] steps=${snapshot.steps} '
        'distance=${snapshot.distanceMeters} '
        'calories=${snapshot.activeCalories}',
      );

      final distance = snapshot.distanceMeters;
      final calories = snapshot.activeCalories;
      if (!snapshot.canSync ||
          snapshot.steps < 0 ||
          distance == null ||
          !distance.isFinite ||
          distance < 0 ||
          calories == null ||
          !calories.isFinite ||
          calories < 0) {
        return ActivitySyncResult(
          status: ActivitySyncStatus.incompleteData,
          snapshot: snapshot,
        );
      }

      if (!snapshot.canSyncToBackend) {
        final localActivity = ActivityEntity(
          id: 'local-${snapshot.source}-${snapshot.date.toIso8601String()}',
          date: snapshot.date,
          steps: snapshot.steps,
          distanceMeters: distance,
          activeCalories: calories,
          source: snapshot.source,
          isDistanceEstimated: snapshot.isDistanceEstimated,
          isCaloriesEstimated: snapshot.isCaloriesEstimated,
          calorieEstimateUsesDefaultWeight:
              snapshot.calorieEstimateUsesDefaultWeight,
          isLocalOnly: true,
        );
        debugPrint('[ActivitySync] Local estimate only; backend PUT skipped');
        return ActivitySyncResult(
          status: ActivitySyncStatus.incompleteData,
          activity: localActivity,
          snapshot: snapshot,
        );
      }

      final activity = await syncDailyActivityUseCase(
        date: snapshot.date,
        steps: snapshot.steps,
        distanceMeters: distance,
        activeCalories: calories,
        source: snapshot.source,
      );
      return ActivitySyncResult(
        status: ActivitySyncStatus.success,
        snapshot: snapshot,
        activity: activity,
      );
    } catch (error, stackTrace) {
      debugPrint('[ActivitySync] failed: $error');
      if (kDebugMode) debugPrintStack(stackTrace: stackTrace);
      return ActivitySyncResult(
        status: ActivitySyncStatus.failed,
        snapshot: snapshot,
        error: error,
      );
    }
  }
}
