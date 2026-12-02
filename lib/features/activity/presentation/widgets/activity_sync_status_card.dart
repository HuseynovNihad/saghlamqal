import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../../data/services/activity_sync_service.dart';
import '../bloc/activity_state.dart';

class ActivitySyncStatusCard extends StatelessWidget {
  const ActivitySyncStatusCard({
    super.key,
    required this.state,
    required this.onRequestPermission,
  });

  final ActivityState state;
  final VoidCallback onRequestPermission;

  @override
  Widget build(BuildContext context) {
    final status = state.syncStatus;
    if (status == null) return const SizedBox.shrink();

    final hasSteps = state.isHealthConnected && state.hasTodayActivity;
    final message = switch (status) {
      ActivitySyncStatus.success => context.l10n.activitySynced,
      ActivitySyncStatus.permissionRequired =>
        context.l10n.activityPermissionRequired,
      ActivitySyncStatus.unavailable => context.l10n.activityUnavailable,
      ActivitySyncStatus.incompleteData =>
        hasSteps
            ? (state.isCaloriesEstimated == true
                  ? context.l10n.activityLocalOnly
                  : context.l10n.activityIncomplete)
            : context.l10n.activityIncompleteNoSteps,
      ActivitySyncStatus.failed =>
        hasSteps
            ? context.l10n.activitySyncFailedLocal
            : context.l10n.activitySyncFailed,
    };

    final showConnect =
        status == ActivitySyncStatus.permissionRequired ||
        (state.connectionStatus == ActivityConnectionStatus.readError);

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Icon(
            showConnect
                ? Icons.health_and_safety_outlined
                : Icons.info_outline_rounded,
            color: AppColors.primary,
            size: 21.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(child: Text(message, style: AppTextStyles.bodySmall)),
          if (showConnect)
            TextButton(
              onPressed: state.isSyncing ? null : onRequestPermission,
              child: Text(context.l10n.activityConnect),
            ),
        ],
      ),
    );
  }
}
