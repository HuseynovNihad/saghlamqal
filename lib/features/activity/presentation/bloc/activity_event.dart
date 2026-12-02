import 'package:equatable/equatable.dart';

abstract class ActivityEvent extends Equatable {
  const ActivityEvent();

  @override
  List<Object?> get props => [];
}

class ActivityStarted extends ActivityEvent {
  const ActivityStarted();
}

class ActivityRefreshRequested extends ActivityEvent {
  const ActivityRefreshRequested();
}

class ActivitySyncRequested extends ActivityEvent {
  final bool requestPermission;

  const ActivitySyncRequested({this.requestPermission = false});

  @override
  List<Object?> get props => [requestPermission];
}

class ActivityHistoryRequested extends ActivityEvent {
  final DateTime from;
  final DateTime to;

  const ActivityHistoryRequested({required this.from, required this.to});

  @override
  List<Object?> get props => [from, to];
}

class ActivityGoalRequested extends ActivityEvent {
  const ActivityGoalRequested();
}

class ActivityGoalUpdated extends ActivityEvent {
  final int stepGoal;

  const ActivityGoalUpdated({required this.stepGoal});

  @override
  List<Object?> get props => [stepGoal];
}
