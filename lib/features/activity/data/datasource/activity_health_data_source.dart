class ActivityHealthSnapshot {
  final DateTime date;
  final int steps;
  final double? distanceMeters;
  final double? activeCalories;
  final String source;
  final bool isDistanceEstimated;
  final bool isCaloriesEstimated;
  final bool calorieEstimateUsesDefaultWeight;

  const ActivityHealthSnapshot({
    required this.date,
    required this.steps,
    required this.distanceMeters,
    required this.activeCalories,
    required this.source,
    this.isDistanceEstimated = false,
    this.isCaloriesEstimated = false,
    this.calorieEstimateUsesDefaultWeight = false,
  });


  bool get hasDistance => distanceMeters != null;

  bool get hasCalories => activeCalories != null;

  bool get hasSteps => steps >= 0;


  bool get hasEstimatedDistance => hasDistance && isDistanceEstimated;

  bool get hasMeasuredDistance => hasDistance && !isDistanceEstimated;

  bool get hasEstimatedCalories => hasCalories && isCaloriesEstimated;

  bool get hasMeasuredCalories => hasCalories && !isCaloriesEstimated;

  bool get canSyncToBackend => canSync && !isCaloriesEstimated;

  bool get canSync {
    final distance = distanceMeters;
    final calories = activeCalories;

    return steps >= 0 &&
        distance != null &&
        distance.isFinite &&
        distance >= 0 &&
        calories != null &&
        calories.isFinite &&
        calories >= 0;
  }


  double? get distanceKm {
    final distance = distanceMeters;

    if (distance == null) {
      return null;
    }

    return distance / 1000;
  }
}


abstract class ActivityHealthDataSource {
  Future<bool> isAvailable();

  Future<bool> hasPermissions();

  Future<bool> requestPermissions();

  Future<ActivityHealthSnapshot> getTodayActivity();

  Future<ActivityHealthSnapshot> getActivityForDate(DateTime date);
}
