import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../utils/activity_date_utils.dart';

class ActivityBarChart extends StatelessWidget {
  const ActivityBarChart({
    super.key,
    required this.dates,
    required this.values,
    required this.monthly,
    this.recorded,
  });

  final List<DateTime> dates;
  final List<int> values;
  final bool monthly;
  final List<bool>? recorded;

  @override
  Widget build(BuildContext context) {
    if (dates.isEmpty ||
        dates.length != values.length ||
        (recorded != null && recorded!.length != dates.length)) {
      return const SizedBox.shrink();
    }

    final maximum = values.fold<int>(0, (a, b) => math.max(a, b));
    final scale = math.max(maximum, 1);
    final locale = Localizations.localeOf(context).toString();
    final weekdayFormat = DateFormat.E(locale);
    final tooltipDateFormat = DateFormat.MMMEd(locale);
    final now = DateTime.now();
    final stepUnit = context.l10n.activityStepUnit;

    return SizedBox(
      height: 185.h,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = monthly
              ? 29.w
              : constraints.maxWidth / dates.length;
          final barWidth = monthly ? 11.w : 20.w;

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: monthly
                  ? itemWidth * dates.length
                  : constraints.maxWidth,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(dates.length, (index) {
                  final date = dates[index];
                  final value = values[index];
                  final hasRecord = recorded?[index] ?? true;
                  final isToday = DateUtils.isSameDay(date, now);
                  final isFuture = ActivityDateUtils.dateOnly(date)
                      .isAfter(ActivityDateUtils.dateOnly(now));
                  final label = monthly
                      ? '${date.day}'
                      : weekdayFormat.format(date);
                  final tooltipValue = hasRecord && !isFuture
                      ? '${ActivityDateUtils.formatNumber(value)} $stepUnit'
                      : '—';
                  final barColor = !hasRecord || isFuture
                      ? AppColors.borderColor
                      : isToday
                          ? AppColors.primary
                          : AppColors.primary.withValues(alpha: 0.30);

                  return Tooltip(
                    key: ValueKey(ActivityDateUtils.key(date)),
                    message: '${tooltipDateFormat.format(date)}\n$tooltipValue',
                    triggerMode: TooltipTriggerMode.tap,
                    preferBelow: false,
                    showDuration: const Duration(seconds: 3),
                    decoration: BoxDecoration(
                      color: AppColors.headline,
                      borderRadius: BorderRadius.circular(9.r),
                    ),
                    textStyle: AppTextStyles.caption.copyWith(
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 7.h,
                    ),
                    child: SizedBox(
                      width: itemWidth,
                      child: ColoredBox(
                        color: Colors.transparent,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  height: !hasRecord || isFuture || value <= 0
                                      ? 3.h
                                      : math.max(5.h, 140.h * value / scale),
                                  width: math.min(barWidth, itemWidth),
                                  decoration: BoxDecoration(
                                    color: barColor,
                                    borderRadius: BorderRadius.circular(7.r),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 9.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  label,
                                  maxLines: 1,
                                  style: AppTextStyles.caption.copyWith(
                                    color: isToday
                                        ? AppColors.primary
                                        : AppColors.bodyText,
                                    fontWeight: isToday
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    fontSize: monthly ? 9.sp : 10.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          );
        },
      ),
    );
  }
}
