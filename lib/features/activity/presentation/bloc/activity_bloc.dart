import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/services/activity_sync_service.dart';
import '../../domain/usecases/get_activity_history_usecase.dart';
import '../../domain/usecases/get_step_goal_usecase.dart';
import '../../domain/usecases/get_today_activity_usecase.dart';
import '../../domain/usecases/update_step_goal_usecase.dart';
import 'activity_event.dart';
import 'activity_state.dart';

class ActivityBloc extends Bloc<ActivityEvent, ActivityState> {
  final GetTodayActivityUseCase getTodayActivityUseCase;
  final GetActivityHistoryUseCase getActivityHistoryUseCase;
  final GetStepGoalUseCase getStepGoalUseCase;
  final UpdateStepGoalUseCase updateStepGoalUseCase;
  final ActivitySyncService activitySyncService;

  bool _todayLoading = false;
  bool _goalLoading = false;
  bool _goalUpdating = false;
  bool _syncing = false;
  bool _pendingPermissionRequest = false;
  int _historyRequestId = 0;
  int _syncRevision = 0;

  ActivityBloc({
    required this.getTodayActivityUseCase,
    required this.getActivityHistoryUseCase,
    required this.getStepGoalUseCase,
    required this.updateStepGoalUseCase,
    required this.activitySyncService,
  }) : super(const ActivityState()) {
    on<ActivityStarted>(_onStarted);
    on<ActivityRefreshRequested>(_onRefreshRequested);
    on<ActivitySyncRequested>(_onSyncRequested);
    on<ActivityHistoryRequested>(_onHistoryRequested);
    on<ActivityGoalRequested>(_onGoalRequested);
    on<ActivityGoalUpdated>(_onGoalUpdated);
  }

  Future<void> _onStarted(
    ActivityStarted event,
    Emitter<ActivityState> emit,
  ) async {
    if (!state.hasTodayActivity) {
      emit(state.copyWith(connectionStatus: ActivityConnectionStatus.checking));
    }
    await _loadToday(emit);
    if (emit.isDone) return;
    await _loadStepGoal(emit);
    if (emit.isDone) return;
    await _syncToday(emit, requestPermission: false);
  }

  Future<void> _onRefreshRequested(
    ActivityRefreshRequested event,
    Emitter<ActivityState> emit,
  ) async {
    await _loadToday(emit);
    if (emit.isDone) return;
    await _loadStepGoal(emit);
    if (emit.isDone) return;
    await _syncToday(emit, requestPermission: false);
  }

  Future<void> _loadToday(Emitter<ActivityState> emit) async {
    if (_todayLoading) return;
    _todayLoading = true;
    final revision = _syncRevision;
    emit(
      state.copyWith(todayStatus: ActivityLoadStatus.loading, todayError: null),
    );
    try {
      final activity = await getTodayActivityUseCase();
      if (emit.isDone) return;
      emit(
        state.copyWith(
          todayStatus: ActivityLoadStatus.success,
          todayActivity:
              revision != _syncRevision ||
                  _syncing ||
                  state.currentTodayActivity?.isLocalOnly == true
              ? state.currentTodayActivity
              : activity,
          todayError: null,
        ),
      );
    } catch (error) {
      if (emit.isDone) return;
      emit(
        state.copyWith(
          todayStatus: ActivityLoadStatus.failure,
          todayError: error.toString(),
        ),
      );
    } finally {
      _todayLoading = false;
    }
  }

  Future<void> _loadStepGoal(Emitter<ActivityState> emit) async {
    if (_goalLoading) return;
    _goalLoading = true;
    emit(
      state.copyWith(goalStatus: ActivityLoadStatus.loading, goalError: null),
    );
    try {
      final goal = await getStepGoalUseCase();
      if (emit.isDone) return;
      emit(
        state.copyWith(
          goalStatus: ActivityLoadStatus.success,
          stepGoal: goal,
          goalError: null,
        ),
      );
    } catch (error) {
      if (emit.isDone) return;
      emit(
        state.copyWith(
          goalStatus: ActivityLoadStatus.failure,
          goalError: error.toString(),
        ),
      );
    } finally {
      _goalLoading = false;
    }
  }

  Future<void> _onSyncRequested(
    ActivitySyncRequested event,
    Emitter<ActivityState> emit,
  ) => _syncToday(emit, requestPermission: event.requestPermission);

  Future<void> _syncToday(
    Emitter<ActivityState> emit, {
    required bool requestPermission,
  }) async {
    if (_syncing) {
      if (requestPermission) {
        _pendingPermissionRequest = true;
      }
      return;
    }
    _syncing = true;
    ++_syncRevision;
    emit(
      state.copyWith(
        isSyncing: true,
        syncStatus: null,
        syncError: null,
        connectionStatus: state.hasTodayActivity
            ? ActivityConnectionStatus.connected
            : ActivityConnectionStatus.checking,
      ),
    );

    try {
      final result = await activitySyncService.syncToday(
        requestPermission: requestPermission,
      );
      if (emit.isDone) return;
      ++_syncRevision;

      final connected = result.snapshot != null || result.activity != null;
      final ActivityConnectionStatus connection;
      if (connected) {
        connection = ActivityConnectionStatus.connected;
      } else if (result.status == ActivitySyncStatus.permissionRequired) {
        connection = ActivityConnectionStatus.notConnected;
      } else if (result.status == ActivitySyncStatus.unavailable) {
        connection = ActivityConnectionStatus.unavailable;
      } else {
        connection = ActivityConnectionStatus.readError;
      }

      emit(
        state.copyWith(
          isSyncing: false,
          connectionStatus: connection,
          syncStatus: result.status,
          syncError: result.error?.toString(),
          healthSnapshot: result.snapshot,
          todayStatus: result.snapshot != null || result.activity != null
              ? ActivityLoadStatus.success
              : state.todayStatus,
          todayActivity:
              result.activity ??
              (state.currentTodayActivity?.isLocalOnly == true
                  ? null
                  : state.currentTodayActivity),
          todayError: result.snapshot != null || result.activity != null
              ? null
              : state.todayError,
        ),
      );

      debugPrint(
        '[ActivityBloc] connection=$connection '
        'sync=${result.status} local=${result.hasLocalActivity} '
        'backend=${result.didSyncBackend}',
      );
    } catch (error) {
      if (emit.isDone) return;
      ++_syncRevision;
      emit(
        state.copyWith(
          isSyncing: false,
          connectionStatus: ActivityConnectionStatus.readError,
          healthSnapshot: null,
          todayActivity: state.currentTodayActivity?.isLocalOnly == true
              ? null
              : state.currentTodayActivity,
          syncStatus: ActivitySyncStatus.failed,
          syncError: error.toString(),
        ),
      );
    } finally {
      _syncing = false;
      if (_pendingPermissionRequest) {
        _pendingPermissionRequest = false;
        if (!isClosed) {
          add(const ActivitySyncRequested(requestPermission: true));
        }
      }
    }
  }

  Future<void> _onHistoryRequested(
    ActivityHistoryRequested event,
    Emitter<ActivityState> emit,
  ) async {
    final requestId = ++_historyRequestId;
    emit(
      state.copyWith(
        historyStatus: ActivityLoadStatus.loading,
        historyError: null,
        historyFrom: event.from,
        historyTo: event.to,
        history: const [],
      ),
    );
    try {
      final activities = await getActivityHistoryUseCase(
        from: event.from,
        to: event.to,
      );
      if (emit.isDone || requestId != _historyRequestId) return;
      final sorted = List.of(activities)
        ..sort((a, b) => a.date.compareTo(b.date));
      emit(
        state.copyWith(
          historyStatus: ActivityLoadStatus.success,
          history: List.unmodifiable(sorted),
          historyError: null,
        ),
      );
    } catch (error) {
      if (emit.isDone || requestId != _historyRequestId) return;
      emit(
        state.copyWith(
          historyStatus: ActivityLoadStatus.failure,
          historyError: error.toString(),
        ),
      );
    }
  }

  Future<void> _onGoalRequested(
    ActivityGoalRequested event,
    Emitter<ActivityState> emit,
  ) => _loadStepGoal(emit);

  Future<void> _onGoalUpdated(
    ActivityGoalUpdated event,
    Emitter<ActivityState> emit,
  ) async {
    if (_goalUpdating) return;
    _goalUpdating = true;
    emit(
      state.copyWith(
        goalUpdateStatus: ActivityLoadStatus.loading,
        goalUpdateError: null,
      ),
    );
    try {
      final updated = await updateStepGoalUseCase(stepGoal: event.stepGoal);
      if (emit.isDone) return;
      emit(
        state.copyWith(
          goalUpdateStatus: ActivityLoadStatus.success,
          goalStatus: ActivityLoadStatus.success,
          stepGoal: updated,
          goalUpdateError: null,
          goalError: null,
        ),
      );
    } catch (error) {
      if (emit.isDone) return;
      emit(
        state.copyWith(
          goalUpdateStatus: ActivityLoadStatus.failure,
          goalUpdateError: error.toString(),
        ),
      );
    } finally {
      _goalUpdating = false;
    }
  }
}
