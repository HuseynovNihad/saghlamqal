import 'package:intl/intl.dart';

enum ActivityPeriod { week, month }

class ActivityDateUtils {
  const ActivityDateUtils._();

  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static DateTime periodStart(DateTime date, ActivityPeriod period) {
    final day = dateOnly(date);
    if (period == ActivityPeriod.week) {
      return DateTime(day.year, day.month, day.day - day.weekday + 1);
    }
    return DateTime(day.year, day.month, 1);
  }

  static DateTime periodEnd(DateTime date, ActivityPeriod period) {
    final start = periodStart(date, period);
    return period == ActivityPeriod.week
        ? DateTime(start.year, start.month, start.day + 6)
        : DateTime(start.year, start.month + 1, 0);
  }

  static DateTime shiftPeriod(
    DateTime date,
    ActivityPeriod period,
    int direction,
  ) {
    if (period == ActivityPeriod.week) {
      final start = periodStart(date, period);
      return DateTime(start.year, start.month, start.day + 7 * direction);
    }
    return DateTime(date.year, date.month + direction, 1);
  }

  static bool canGoForward(DateTime date, ActivityPeriod period) {
    final next = shiftPeriod(date, period, 1);
    return !periodStart(next, period).isAfter(dateOnly(DateTime.now()));
  }

  static List<DateTime> days(DateTime date, ActivityPeriod period) {
    final start = periodStart(date, period);
    final count = period == ActivityPeriod.week
        ? 7
        : DateTime(start.year, start.month + 1, 0).day;
    return List.generate(
      count,
      (i) => DateTime(start.year, start.month, start.day + i),
    );
  }

  static String key(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  static String formatNumber(int value) => value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ' ',
  );

  static String periodLabel(
    DateTime date,
    ActivityPeriod period, {
    String locale = 'az',
  }) {
    if (period == ActivityPeriod.month) {
      return DateFormat.yMMMM(locale).format(date);
    }

    final from = periodStart(date, period);
    final to = periodEnd(date, period);
    final shortDate = DateFormat.MMMd(locale);
    final dateWithYear = DateFormat.yMMMd(locale);

    if (from.year != to.year) {
      return '${dateWithYear.format(from)} – ${dateWithYear.format(to)}';
    }

    final endLabel = to.year == DateTime.now().year
        ? shortDate.format(to)
        : dateWithYear.format(to);

    return '${shortDate.format(from)} – $endLabel';
  }
}
