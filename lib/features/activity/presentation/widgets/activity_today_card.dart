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
import 'activity_progress_ring.dart';
import 'activity_surface.dart';

class ActivityTodayCard extends StatelessWidget {
  const ActivityTodayCard({
    super.key,
    required this.state,
    required this.onChangeGoal,
  });

  final ActivityState state;
  final VoidCallback onChangeGoal;

  void _connect(BuildContext context) => context.read<ActivityBloc>().add(
    const ActivitySyncRequested(requestPermission: true),
  );

  void _refresh(BuildContext context) => context.read<ActivityBloc>().add(
    const ActivitySyncRequested(requestPermission: false),
  );

  @override
  Widget build(BuildContext context) {
    final connected = state.isHealthConnected && state.hasTodayActivity;
    final checking =
        state.connectionStatus == ActivityConnectionStatus.checking;
    final goal = state.dailyStepGoal;

    return ActivitySurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 44.w,
                width: 44.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF6EC),
                  borderRadius: BorderRadius.circular(13.r),
                ),
                child: Icon(
                  Icons.directions_walk_rounded,
                  color: AppColors.primary,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  context.l10n.activityTodaySteps,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.headline,
                  ),
                ),
              ),
              if (state.isSyncing)
                SizedBox(
                  height: 18.w,
                  width: 18.w,
                  child: const CircularProgressIndicator(
                    color: AppColors.primary,
                    strokeWidth: 2,
                  ),
                ),
            ],
          ),
          SizedBox(height: 24.h),
          if (connected) ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          ActivityDateUtils.formatNumber(state.steps),
                          style: AppTextStyles.h1.copyWith(fontSize: 33.sp),
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        goal > 0
                            ? context.l10n.activityGoalOf(
                                ActivityDateUtils.formatNumber(goal),
                              )
                            : context.l10n.activityGoalUnavailable,
                        style: AppTextStyles.caption,
                      ),
                      SizedBox(height: 12.h),
                      if (goal > 0)
                        Text(
                          state.isGoalCompleted
                              ? context.l10n.activityGoalCompleted
                              : context.l10n.activityStepsRemaining(
                                  ActivityDateUtils.formatNumber(
                                    state.remainingSteps,
                                  ),
                                ),
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.success,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                ActivityProgressRing(
                  progress: state.progress,
                  label: goal > 0 ? '${state.progressPercentage}%' : '—',
                ),
              ],
            ),
            if (state.steps == 0) ...[
              SizedBox(height: 14.h),
              Text(context.l10n.activityNoSteps, style: AppTextStyles.caption),
            ],
            if (state.syncStatus == ActivitySyncStatus.incompleteData ||
                state.syncStatus == ActivitySyncStatus.failed) ...[
              SizedBox(height: 14.h),
              Text(
                state.syncStatus == ActivitySyncStatus.failed
                    ? (state.hasLocalActivity
                          ? context.l10n.activitySyncFailedLocal
                          : context.l10n.activitySyncFailed)
                    : (state.hasLocalActivity
                          ? context.l10n.activityIncomplete
                          : context.l10n.activityIncompleteNoSteps),
                style: AppTextStyles.caption,
              ),
              TextButton(
                onPressed: state.isSyncing ? null : () => _refresh(context),
                child: Text(context.l10n.commonRetry),
              ),
            ],
          ] else if (checking || state.isSyncing) ...[
            SizedBox(
              height: 100.h,
              child: const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              ),
            ),
            Text(context.l10n.activityChecking, style: AppTextStyles.caption),
          ] else ...[
            Text(context.l10n.activityStartTracking, style: AppTextStyles.h3),
            SizedBox(height: 8.h),
            Text(
              state.connectionStatus == ActivityConnectionStatus.unavailable
                  ? context.l10n.activityUnavailable
                  : state.connectionStatus == ActivityConnectionStatus.readError
                  ? context.l10n.activityReadError
                  : context.l10n.activityConnectPrompt,
              style: AppTextStyles.bodySmall,
            ),
            SizedBox(height: 14.h),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: state.isSyncing ? null : () => _connect(context),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                icon: const Icon(Icons.link_rounded),
                label: Text(context.l10n.activityConnectHealth),
              ),
            ),
          ],
          SizedBox(height: 22.h),
          Divider(height: 1, color: AppColors.borderColor),
          SizedBox(height: 14.h),
          InkWell(
            onTap: state.isGoalUpdating ? null : onChangeGoal,
            borderRadius: BorderRadius.circular(10.r),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Row(
                children: [
                  Icon(
                    Icons.tune_rounded,
                    color: AppColors.primary,
                    size: 19.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      context.l10n.activityChangeGoal,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  if (state.isGoalUpdating)
                    SizedBox(
                      width: 17.w,
                      height: 17.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    )
                  else
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.primary,
                      size: 21.sp,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
