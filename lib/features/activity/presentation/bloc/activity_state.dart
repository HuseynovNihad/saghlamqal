import 'package:equatable/equatable.dart';

import '../../data/datasource/activity_health_data_source.dart';
import '../../data/services/activity_sync_service.dart';
import '../../domain/entities/activity_entity.dart';
import '../../domain/entities/step_goal_entity.dart';

enum ActivityLoadStatus { initial, loading, success, failure }

enum ActivityConnectionStatus {
  initial,
  checking,
  notConnected,
  connected,
  unavailable,
  readError,
}

class ActivityState extends Equatable {
  final ActivityLoadStatus todayStatus;
  final ActivityLoadStatus historyStatus;
  final ActivityLoadStatus goalStatus;
  final ActivityLoadStatus goalUpdateStatus;
  final ActivityConnectionStatus connectionStatus;
  final bool isSyncing;
  final ActivitySyncStatus? syncStatus;
  final ActivityEntity? todayActivity;
  final ActivityHealthSnapshot? healthSnapshot;
  final List<ActivityEntity> _history;
  final StepGoalEntity? stepGoal;
  final DateTime? historyFrom;
  final DateTime? historyTo;
  final String? todayError;
  final String? historyError;
  final String? goalError;
  final String? goalUpdateError;
  final String? syncError;

  const ActivityState({
    this.todayStatus = ActivityLoadStatus.initial,
    this.historyStatus = ActivityLoadStatus.initial,
    this.goalStatus = ActivityLoadStatus.initial,
    this.goalUpdateStatus = ActivityLoadStatus.initial,
    this.connectionStatus = ActivityConnectionStatus.initial,
    this.isSyncing = false,
    this.syncStatus,
    this.todayActivity,
    this.healthSnapshot,
    List<ActivityEntity> history = const [],
    this.stepGoal,
    this.historyFrom,
    this.historyTo,
    this.todayError,
    this.historyError,
    this.goalError,
    this.goalUpdateError,
    this.syncError,
  }) : _history = history;

  bool get isHealthConnected =>
      connectionStatus == ActivityConnectionStatus.connected;

  static DateTime _day(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool _isToday(DateTime date) => _day(date) == _day(DateTime.now());

  ActivityHealthSnapshot? get todayHealthSnapshot {
    final snapshot = healthSnapshot;
    return snapshot != null && _isToday(snapshot.date) ? snapshot : null;
  }

  ActivityEntity? get currentTodayActivity {
    final activity = todayActivity;
    return activity != null && _isToday(activity.date) ? activity : null;
  }

  bool get hasTodayActivity =>
      isHealthConnected &&
      (todayHealthSnapshot != null || currentTodayActivity != null);

  int get steps => !isHealthConnected
      ? 0
      : (todayHealthSnapshot?.steps ?? currentTodayActivity?.steps ?? 0);

  double? get distanceMeters {
    if (!isHealthConnected) return null;
    final snapshot = todayHealthSnapshot;
    return snapshot != null
        ? snapshot.distanceMeters
        : currentTodayActivity?.distanceMeters;
  }

  double? get activeCalories {
    if (!isHealthConnected) return null;
    final snapshot = todayHealthSnapshot;
    return snapshot != null
        ? snapshot.activeCalories
        : currentTodayActivity?.activeCalories;
  }

  bool get hasActiveCalories => activeCalories != null;
  bool get hasDistance => distanceMeters != null;

  bool? get isCaloriesEstimated {
    if (!hasActiveCalories) return null;
    final snapshot = todayHealthSnapshot;
    return snapshot != null
        ? snapshot.isCaloriesEstimated
        : currentTodayActivity?.isCaloriesEstimated;
  }

  bool? get isDistanceEstimated {
    if (!hasDistance) return null;
    final snapshot = todayHealthSnapshot;
    return snapshot != null
        ? snapshot.isDistanceEstimated
        : currentTodayActivity?.isDistanceEstimated;
  }

  bool? get calorieEstimateUsesDefaultWeight {
    if (isCaloriesEstimated != true) return null;
    final snapshot = todayHealthSnapshot;
    return snapshot != null
        ? snapshot.calorieEstimateUsesDefaultWeight
        : currentTodayActivity?.calorieEstimateUsesDefaultWeight;
  }

  bool get hasLocalActivity =>
      isHealthConnected &&
      (currentTodayActivity?.isLocalOnly == true ||
          (todayHealthSnapshot != null &&
              syncStatus != ActivitySyncStatus.success));

  List<ActivityEntity> get history {
    final snapshot = todayHealthSnapshot;
    final from = historyFrom;
    final to = historyTo;
    if (!isHealthConnected || snapshot == null || from == null || to == null) {
      return _history;
    }

    final day = _day(snapshot.date);
    if (day.isBefore(_day(from)) || day.isAfter(_day(to))) {
      return _history;
    }

    final distance = snapshot.distanceMeters;
    final calories = snapshot.activeCalories;
    if (distance == null || calories == null) return _history;

    final remote = currentTodayActivity;
    final synced =
        syncStatus == ActivitySyncStatus.success &&
        remote != null &&
        !remote.isLocalOnly;
    final current = ActivityEntity(
      id: synced
          ? remote.id
          : 'local-${snapshot.source}-${snapshot.date.toIso8601String()}',
      date: snapshot.date,
      steps: snapshot.steps,
      distanceMeters: distance,
      activeCalories: calories,
      source: snapshot.source,
      lastSyncedAt: synced ? remote.lastSyncedAt : null,
      createdAt: synced ? remote.createdAt : null,
      updatedAt: synced ? remote.updatedAt : null,
      isDistanceEstimated: snapshot.isDistanceEstimated,
      isCaloriesEstimated: snapshot.isCaloriesEstimated,
      calorieEstimateUsesDefaultWeight:
          snapshot.calorieEstimateUsesDefaultWeight,
      isLocalOnly: !synced,
    );

    final merged = _history.where((item) => _day(item.date) != day).toList()
      ..add(current)
      ..sort((a, b) => a.date.compareTo(b.date));
    return List.unmodifiable(merged);
  }

  int stepsForDate(DateTime date) {
    final snapshot = todayHealthSnapshot;
    if (isHealthConnected &&
        snapshot != null &&
        _day(snapshot.date) == _day(date)) {
      return snapshot.steps;
    }
    for (final item in _history) {
      if (_day(item.date) == _day(date)) return item.steps;
    }
    return 0;
  }

  int get dailyStepGoal => stepGoal?.effectiveStepGoal ?? 0;
  double get progress =>
      hasTodayActivity ? (stepGoal?.progressFor(steps) ?? 0) : 0;
  int get progressPercentage =>
      hasTodayActivity ? (stepGoal?.progressPercentage(steps) ?? 0) : 0;
  int get remainingSteps => stepGoal?.remainingSteps(steps) ?? 0;
  bool get isGoalCompleted =>
      hasTodayActivity && (stepGoal?.isCompleted(steps) ?? false);
  bool get hasStepGoal => stepGoal != null;
  bool get isInitialLoading =>
      connectionStatus == ActivityConnectionStatus.checking ||
      (todayStatus == ActivityLoadStatus.loading &&
          connectionStatus == ActivityConnectionStatus.initial);
  bool get isHistoryLoading => historyStatus == ActivityLoadStatus.loading;
  bool get isGoalUpdating => goalUpdateStatus == ActivityLoadStatus.loading;
  bool get isSyncSuccessful => syncStatus == ActivitySyncStatus.success;
  bool get requiresHealthPermission =>
      connectionStatus == ActivityConnectionStatus.notConnected ||
      syncStatus == ActivitySyncStatus.permissionRequired;

  static const Object _unset = Object();

  ActivityState copyWith({
    ActivityLoadStatus? todayStatus,
    ActivityLoadStatus? historyStatus,
    ActivityLoadStatus? goalStatus,
    ActivityLoadStatus? goalUpdateStatus,
    ActivityConnectionStatus? connectionStatus,
    bool? isSyncing,
    Object? syncStatus = _unset,
    Object? todayActivity = _unset,
    Object? healthSnapshot = _unset,
    List<ActivityEntity>? history,
    Object? stepGoal = _unset,
    Object? historyFrom = _unset,
    Object? historyTo = _unset,
    Object? todayError = _unset,
    Object? historyError = _unset,
    Object? goalError = _unset,
    Object? goalUpdateError = _unset,
    Object? syncError = _unset,
  }) {
    return ActivityState(
      todayStatus: todayStatus ?? this.todayStatus,
      historyStatus: historyStatus ?? this.historyStatus,
      goalStatus: goalStatus ?? this.goalStatus,
      goalUpdateStatus: goalUpdateStatus ?? this.goalUpdateStatus,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      isSyncing: isSyncing ?? this.isSyncing,
      syncStatus: identical(syncStatus, _unset)
          ? this.syncStatus
          : syncStatus as ActivitySyncStatus?,
      todayActivity: identical(todayActivity, _unset)
          ? this.todayActivity
          : todayActivity as ActivityEntity?,
      healthSnapshot: identical(healthSnapshot, _unset)
          ? this.healthSnapshot
          : healthSnapshot as ActivityHealthSnapshot?,
      history: history ?? _history,
      stepGoal: identical(stepGoal, _unset)
          ? this.stepGoal
          : stepGoal as StepGoalEntity?,
      historyFrom: identical(historyFrom, _unset)
          ? this.historyFrom
          : historyFrom as DateTime?,
      historyTo: identical(historyTo, _unset)
          ? this.historyTo
          : historyTo as DateTime?,
      todayError: identical(todayError, _unset)
          ? this.todayError
          : todayError as String?,
      historyError: identical(historyError, _unset)
          ? this.historyError
          : historyError as String?,
      goalError: identical(goalError, _unset)
          ? this.goalError
          : goalError as String?,
      goalUpdateError: identical(goalUpdateError, _unset)
          ? this.goalUpdateError
          : goalUpdateError as String?,
      syncError: identical(syncError, _unset)
          ? this.syncError
          : syncError as String?,
    );
  }

  @override
  List<Object?> get props => [
    todayStatus,
    historyStatus,
    goalStatus,
    goalUpdateStatus,
    connectionStatus,
    isSyncing,
    syncStatus,
    todayActivity,
    healthSnapshot,
    _history,
    stepGoal,
    historyFrom,
    historyTo,
    todayError,
    historyError,
    goalError,
    goalUpdateError,
    syncError,
  ];
}
