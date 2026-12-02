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

class ActivitySummaryCard extends StatelessWidget {
  const ActivitySummaryCard({super.key, this.onTap});
  final VoidCallback? onTap;

  void _connect(BuildContext context) {
    context.read<ActivityBloc>().add(
      const ActivitySyncRequested(requestPermission: true),
    );
  }

  void _retry(BuildContext context) {
    context.read<ActivityBloc>().add(
      const ActivitySyncRequested(requestPermission: false),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityBloc, ActivityState>(
      builder: (context, state) {
        final connected = state.isHealthConnected;
        final checking =
            state.connectionStatus == ActivityConnectionStatus.checking;
        return ActivitySurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(12.r),
                child: Row(
                  children: [
                    Container(
                      width: 42.w,
                      height: 42.w,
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.activityTodayTitle,
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.headline,
                              fontSize: 15.sp,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            connected && state.dailyStepGoal > 0
                                ? context.l10n.activityDailyGoal(
                                    ActivityDateUtils.formatNumber(
                                      state.dailyStepGoal,
                                    ),
                                  )
                                : context.l10n.activityTrackSteps,
                            style: AppTextStyles.caption.copyWith(
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (state.isSyncing)
                      SizedBox(
                        width: 18.w,
                        height: 18.w,
                        child: const CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 2,
                        ),
                      )
                    else if (onTap != null)
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 23.sp,
                        color: AppColors.bodyText,
                      ),
                  ],
                ),
              ),
              SizedBox(height: 18.h),
              if (connected && state.hasTodayActivity) ...[
                InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(12.r),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    ActivityDateUtils.formatNumber(state.steps),
                                    style: AppTextStyles.h1.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    context.l10n.activityStepUnit,
                                    style: AppTextStyles.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 11.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.local_fire_department_rounded,
                                  color: AppColors.warning,
                                  size: 18.sp,
                                ),
                                SizedBox(width: 5.w),
                                Flexible(
                                  child: Text(
                                    '${context.l10n.activityActiveCalories}: ${state.activeCalories == null ? '—' : '${state.isCaloriesEstimated == true ? '~' : ''}${state.activeCalories!.round()} ${context.l10n.activityCalorieUnit}'}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),
                      ActivityProgressRing(
                        size: 90,
                        progress: state.progress,
                        label: state.dailyStepGoal > 0
                            ? '${state.progressPercentage}%'
                            : '—',
                      ),
                    ],
                  ),
                ),
                if (state.steps == 0) ...[
                  SizedBox(height: 12.h),
                  Text(
                    context.l10n.activityNoSteps,
                    style: AppTextStyles.caption,
                  ),
                ],

                // if (state.isCaloriesEstimated == true) ...[
                //   SizedBox(height: 8.h),
                //   Text(
                //     state.calorieEstimateUsesDefaultWeight == true
                //         ? context.l10n.activityDefaultWeightNote
                //         : context.l10n.activityEstimated,
                //     style: AppTextStyles.caption,
                //   ),
                // ],
                if ((state.syncStatus == ActivitySyncStatus.incompleteData &&
                        state.isCaloriesEstimated != true) ||
                    state.syncStatus == ActivitySyncStatus.failed) ...[
                  SizedBox(height: 13.h),
                  _message(
                    state.syncStatus == ActivitySyncStatus.failed
                        ? context.l10n.activitySyncFailedLocal
                        : context.l10n.activityIncomplete,
                    action: context.l10n.activityRetry,
                    onPressed: state.isSyncing ? null : () => _retry(context),
                  ),
                ],
              ] else if (checking || state.isSyncing) ...[
                SizedBox(
                  height: 62.h,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                Text(
                  context.l10n.activityChecking,
                  style: AppTextStyles.caption,
                ),
              ] else ...[
                _message(
                  state.connectionStatus == ActivityConnectionStatus.unavailable
                      ? context.l10n.activityUnavailable
                      : state.connectionStatus ==
                            ActivityConnectionStatus.readError
                      ? context.l10n.activityReadError
                      : context.l10n.activityConnectPrompt,
                  action:
                      state.connectionStatus ==
                          ActivityConnectionStatus.readError
                      ? context.l10n.activityReconnect
                      : context.l10n.activityConnect,
                  onPressed: () => _connect(context),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _message(
    String text, {
    required String action,
    required VoidCallback? onPressed,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
      decoration: BoxDecoration(
        color: AppColors.disabledSurface,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.caption.copyWith(
                fontSize: 11.sp,
                height: 1.45,
              ),
            ),
          ),
          SizedBox(width: 6.w),
          TextButton(
            onPressed: onPressed,
            child: Text(
              action,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
