import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../bloc/activity_state.dart';
import '../utils/activity_date_utils.dart';
import 'activity_bar_chart.dart';
import 'activity_surface.dart';

class ActivityHistoryCard extends StatelessWidget {
  const ActivityHistoryCard({
    super.key,
    required this.state,
    required this.period,
    required this.selectedDate,
    required this.onPeriodChanged,
    required this.onDateChanged,
    required this.onRetry,
  });

  final ActivityState state;
  final ActivityPeriod period;
  final DateTime selectedDate;
  final ValueChanged<ActivityPeriod> onPeriodChanged;
  final ValueChanged<int> onDateChanged;
  final VoidCallback onRetry;

  bool get _matchesSelectedRange {
    return state.historyFrom != null &&
        state.historyTo != null &&
        ActivityDateUtils.key(state.historyFrom!) ==
            ActivityDateUtils.key(
              ActivityDateUtils.periodStart(selectedDate, period),
            ) &&
        ActivityDateUtils.key(state.historyTo!) ==
            ActivityDateUtils.key(
              ActivityDateUtils.periodEnd(selectedDate, period),
            );
  }

  @override
  Widget build(BuildContext context) {
    final dates = ActivityDateUtils.days(selectedDate, period);
    final byDate = <String, int>{};
    if (_matchesSelectedRange &&
        state.historyStatus == ActivityLoadStatus.success) {
      for (final item in state.history) {
        byDate[ActivityDateUtils.key(item.date)] = item.steps;
      }
    }
    final current = state.displayedTodayActivity;
    final localInRange =
        current != null &&
        dates.any(
          (day) =>
              ActivityDateUtils.key(day) == ActivityDateUtils.key(current.date),
        );
    if (current != null && localInRange) {
      byDate[ActivityDateUtils.key(current.date)] = current.steps;
    }
    final today = ActivityDateUtils.dateOnly(DateTime.now());
    final recorded = dates
        .map(
          (day) =>
              !ActivityDateUtils.dateOnly(day).isAfter(today) &&
              byDate.containsKey(ActivityDateUtils.key(day)),
        )
        .toList();
    final values = dates
        .map(
          (date) => ActivityDateUtils.dateOnly(date).isAfter(today)
              ? 0
              : byDate[ActivityDateUtils.key(date)] ?? 0,
        )
        .toList();
    final total = values.fold<int>(0, (sum, steps) => sum + steps);
    final recordedDays = recorded.where((hasRecord) => hasRecord).length;
    final average = recordedDays == 0 ? 0 : (total / recordedDays).round();
    final loaded =
        _matchesSelectedRange &&
        state.historyStatus == ActivityLoadStatus.success;
    final loading =
        !_matchesSelectedRange ||
        state.historyStatus == ActivityLoadStatus.loading ||
        state.historyStatus == ActivityLoadStatus.initial;

    return ActivitySurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.activityHistoryTitle,
            style: AppTextStyles.h3.copyWith(fontSize: 17.sp),
          ),
          SizedBox(height: 16.h),
          _PeriodSelector(selected: period, onChanged: onPeriodChanged),
          SizedBox(height: 18.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => onDateChanged(-1),
                icon: const Icon(Icons.chevron_left_rounded),
                color: AppColors.bodyText,
              ),
              Expanded(
                child: Text(
                  dates.isEmpty || period == ActivityPeriod.month
                      ? MaterialLocalizations.of(
                          context,
                        ).formatMonthYear(selectedDate)
                      : '${MaterialLocalizations.of(context).formatShortDate(dates.first)} – ${MaterialLocalizations.of(context).formatShortDate(dates.last)}',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.headline,
                  ),
                ),
              ),
              IconButton(
                onPressed: ActivityDateUtils.canGoForward(selectedDate, period)
                    ? () => onDateChanged(1)
                    : null,
                icon: const Icon(Icons.chevron_right_rounded),
                color: AppColors.bodyText,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          if (loading)
            SizedBox(
              height: 185.h,
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                  strokeWidth: 2,
                ),
              ),
            )
          else if (state.historyStatus == ActivityLoadStatus.failure)
            SizedBox(
              height: 185.h,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context.l10n.activityHistoryFailed,
                      style: AppTextStyles.bodySmall,
                    ),
                    TextButton(
                      onPressed: onRetry,
                      child: Text(context.l10n.commonRetry),
                    ),
                  ],
                ),
              ),
            )
          else
            ActivityBarChart(
              dates: dates,
              values: values,
              monthly: period == ActivityPeriod.month,
              recorded: recorded,
            ),
          SizedBox(height: 20.h),
          Divider(color: AppColors.borderColor, height: 1),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: _Statistic(
                  label: context.l10n.activityTotalSteps,
                  value: loaded && recordedDays > 0
                      ? ActivityDateUtils.formatNumber(total)
                      : '—',
                ),
              ),
              Expanded(
                child: _Statistic(
                  label: context.l10n.activityDailyAverage,
                  value: loaded && recordedDays > 0
                      ? ActivityDateUtils.formatNumber(average)
                      : '—',
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            context.l10n.activityAverageNote,
            style: AppTextStyles.caption.copyWith(fontSize: 10.sp),
          ),
          if (loaded && localInRange && state.hasLocalActivity) ...[
            SizedBox(height: 6.h),
            Text(
              context.l10n.activityHistoryLocalNote,
              style: AppTextStyles.caption.copyWith(fontSize: 10.sp),
            ),
          ],
        ],
      ),
    );
  }
}

class _Statistic extends StatelessWidget {
  const _Statistic({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: AppTextStyles.caption),
      SizedBox(height: 6.h),
      Text(value, style: AppTextStyles.h3),
    ],
  );
}

class _PeriodSelector extends StatelessWidget {
  const _PeriodSelector({required this.selected, required this.onChanged});
  final ActivityPeriod selected;
  final ValueChanged<ActivityPeriod> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(4.w),
    decoration: BoxDecoration(
      color: AppColors.disabledSurface,
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Row(
      children: [
        _button(context.l10n.activityWeekly, ActivityPeriod.week),
        _button(context.l10n.activityMonthly, ActivityPeriod.month),
      ],
    ),
  );

  Widget _button(String label, ActivityPeriod period) {
    final active = selected == period;
    return Expanded(
      child: InkWell(
        onTap: () => onChanged(period),
        borderRadius: BorderRadius.circular(9.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(vertical: 11.h),
          decoration: BoxDecoration(
            color: active ? AppColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(9.r),
          ),
          child: Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: active ? AppColors.primary : AppColors.bodyText,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
