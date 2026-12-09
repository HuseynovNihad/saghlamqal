class ActivityDailyRequestModel {
  final DateTime date;
  final int steps;
  final double? distanceMeters;
  final double? activeCalories;
  final String source;
  final bool? isDistanceEstimated;
  final bool? isCaloriesEstimated;
  final bool? calorieEstimateUsesDefaultWeight;

  const ActivityDailyRequestModel({
    required this.date,
    required this.steps,
    required this.distanceMeters,
    required this.activeCalories,
    required this.source,
    this.isDistanceEstimated,
    this.isCaloriesEstimated,
    this.calorieEstimateUsesDefaultWeight,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': _formatDate(date),
      'steps': steps,
      'distanceMeters': distanceMeters,
      'activeCalories': activeCalories,
      'source': source,
      'isDistanceEstimated': distanceMeters == null
          ? null
          : isDistanceEstimated,
      'isCaloriesEstimated': activeCalories == null
          ? null
          : isCaloriesEstimated,
      'calorieEstimateUsesDefaultWeight':
          activeCalories != null && isCaloriesEstimated == true
          ? calorieEstimateUsesDefaultWeight
          : null,
    };
  }

  static String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }
}
