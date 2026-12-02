import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../bloc/activity_state.dart';
import 'activity_surface.dart';

class ActivityMetricsSection extends StatelessWidget {
  const ActivityMetricsSection({super.key, required this.state});
  final ActivityState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final calories = state.activeCalories;
    final distance = state.distanceMeters;
    final estimatedCalories = state.isCaloriesEstimated == true;
    final estimatedDistance = state.isDistanceEstimated == true;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _MetricCard(
              icon: Icons.local_fire_department_rounded,
              color: AppColors.warning,
              background: const Color(0xFFFFF5E6),
              label: l10n.activityActiveCalories,
              value: calories == null
                  ? '—'
                  : '${estimatedCalories ? '~' : ''}${calories.round()} ${l10n.activityCalorieUnit}',
              note: calories != null && estimatedCalories
                  ? (state.calorieEstimateUsesDefaultWeight == true
                        ? l10n.activityDefaultWeightNote
                        : l10n.activityEstimated)
                  : null,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _MetricCard(
              icon: Icons.route_rounded,
              color: AppColors.secondary,
              background: const Color(0xFFE9F7FD),
              label: l10n.activityDistance,
              value: distance == null
                  ? '—'
                  : '${estimatedDistance ? '~' : ''}${(distance / 1000).toStringAsFixed(2)} ${l10n.activityDistanceUnit}',
              note: distance != null && estimatedDistance
                  ? l10n.activityEstimated
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.color,
    required this.background,
    required this.label,
    required this.value,
    this.note,
  });
  final IconData icon;
  final Color color;
  final Color background;
  final String label;
  final String value;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return ActivitySurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 37.w,
            width: 37.w,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(11.r),
            ),
            child: Icon(icon, color: color, size: 21.sp),
          ),
          SizedBox(height: 14.h),
          Text(label, style: AppTextStyles.caption),
          SizedBox(height: 5.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: AppTextStyles.h3.copyWith(fontSize: 17.sp),
            ),
          ),
          if (note != null) ...[
            SizedBox(height: 5.h),
            Text(note!, style: AppTextStyles.caption.copyWith(fontSize: 10.sp)),
          ],
        ],
      ),
    );
  }
}
