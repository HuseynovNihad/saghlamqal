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
  bool get didSyncBackend => isSuccess && activity != null && !hasLocalActivity;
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

      if (!snapshot.canSyncToBackend) {
        return ActivitySyncResult(
          status: ActivitySyncStatus.incompleteData,
          snapshot: snapshot,
        );
      }

      final activity = await syncDailyActivityUseCase(
        date: snapshot.date,
        steps: snapshot.steps,
        distanceMeters: snapshot.distanceMeters,
        activeCalories: snapshot.activeCalories,
        source: snapshot.source,
        isDistanceEstimated: snapshot.hasDistance
            ? snapshot.isDistanceEstimated
            : null,
        isCaloriesEstimated: snapshot.hasCalories
            ? snapshot.isCaloriesEstimated
            : null,
        calorieEstimateUsesDefaultWeight: snapshot.hasEstimatedCalories
            ? snapshot.calorieEstimateUsesDefaultWeight
            : null,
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
