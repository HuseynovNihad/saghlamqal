import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../../data/services/activity_sync_service.dart';
import '../bloc/activity_bloc.dart';
import '../bloc/activity_event.dart';
import '../bloc/activity_state.dart';
import '../utils/activity_date_utils.dart';
import '../widgets/activity_history_card.dart';
import '../widgets/activity_metrics_section.dart';
import '../widgets/activity_step_goal_dialog.dart';
import '../widgets/activity_sync_status_card.dart';
import '../widgets/activity_today_card.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  ActivityPeriod _period = ActivityPeriod.week;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    final bloc = context.read<ActivityBloc>();
    if (bloc.state.todayStatus == ActivityLoadStatus.initial ||
        bloc.state.goalStatus == ActivityLoadStatus.initial) {
      bloc.add(const ActivityStarted());
    }
    _loadHistory();
  }

  void _loadHistory() {
    context.read<ActivityBloc>().add(
      ActivityHistoryRequested(
        from: ActivityDateUtils.periodStart(_selectedDate, _period),
        to: ActivityDateUtils.periodEnd(_selectedDate, _period),
      ),
    );
  }

  void _changePeriod(ActivityPeriod period) {
    if (_period == period) return;
    setState(() {
      _period = period;
      _selectedDate = DateTime.now();
    });
    _loadHistory();
  }

  void _changeDate(int direction) {
    if (direction > 0 &&
        !ActivityDateUtils.canGoForward(_selectedDate, _period))
      return;
    setState(() {
      _selectedDate = ActivityDateUtils.shiftPeriod(
        _selectedDate,
        _period,
        direction,
      );
    });
    _loadHistory();
  }

  Future<void> _refresh() async {
    final bloc = context.read<ActivityBloc>();
    final done = Completer<void>();
    var sawLoading = false;
    late final StreamSubscription<ActivityState> subscription;
    subscription = bloc.stream.listen((value) {
      if (value.todayStatus == ActivityLoadStatus.loading) sawLoading = true;
      if (sawLoading &&
          value.todayStatus != ActivityLoadStatus.loading &&
          !done.isCompleted) {
        done.complete();
      }
    });

    bloc.add(const ActivityRefreshRequested());
    _loadHistory();
    try {
      await done.future.timeout(const Duration(seconds: 35));
    } on TimeoutException {
    } finally {
      await subscription.cancel();
    }
  }

  void _sync() {
    context.read<ActivityBloc>().add(const ActivitySyncRequested());
  }

  Future<void> _changeGoal(ActivityState state) async {
    final goal = await ActivityStepGoalDialog.show(
      context,
      currentGoal: state.dailyStepGoal,
    );
    if (!mounted || goal == null) return;
    context.read<ActivityBloc>().add(ActivityGoalUpdated(stepGoal: goal));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          color: AppColors.headline,
        ),
        title: Text(context.l10n.activityPageTitle, style: AppTextStyles.h3),
        actions: [
          BlocBuilder<ActivityBloc, ActivityState>(
            builder: (context, state) {
              return IconButton(
                tooltip: context.l10n.activityRefreshHealth,
                onPressed: state.isSyncing ? null : _sync,
                icon: state.isSyncing
                    ? SizedBox(
                        width: 19.w,
                        height: 19.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : const Icon(
                        Icons.refresh_rounded,
                        color: AppColors.headline,
                      ),
              );
            },
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: BlocConsumer<ActivityBloc, ActivityState>(
        listenWhen: (previous, current) =>
            previous.goalUpdateStatus != current.goalUpdateStatus ||
            previous.syncStatus != current.syncStatus,
        listener: (context, state) {
          if (state.goalUpdateStatus == ActivityLoadStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(context.l10n.activityGoalUpdated)),
            );
          } else if (state.goalUpdateStatus == ActivityLoadStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(context.l10n.activityGoalUpdateFailed)),
            );
          }
          if (state.syncStatus == ActivitySyncStatus.success) {
            _loadHistory();
          }
        },
        builder: (context, state) {
          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: _refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 32.h),
              children: [
                ActivityTodayCard(
                  state: state,
                  onChangeGoal: () => _changeGoal(state),
                ),
                SizedBox(height: 16.h),
                ActivityMetricsSection(state: state),
                SizedBox(height: 20.h),
                ActivityHistoryCard(
                  state: state,
                  period: _period,
                  selectedDate: _selectedDate,
                  onPeriodChanged: _changePeriod,
                  onDateChanged: _changeDate,
                  onRetry: _loadHistory,
                ),
                if (state.syncStatus != null) ...[
                  SizedBox(height: 16.h),
                  ActivitySyncStatusCard(
                    state: state,
                    onRequestPermission: () => context.read<ActivityBloc>().add(
                      const ActivitySyncRequested(requestPermission: true),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
