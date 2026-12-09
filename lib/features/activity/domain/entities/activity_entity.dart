class ActivityEntity {
  final String id;
  final DateTime date;
  final int steps;
  final double? distanceMeters;
  final double? activeCalories;
  final String source;
  final DateTime? lastSyncedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? isDistanceEstimated;
  final bool? isCaloriesEstimated;
  final bool? calorieEstimateUsesDefaultWeight;
  final bool isLocalOnly;

  const ActivityEntity({
    required this.id,
    required this.date,
    required this.steps,
    required this.distanceMeters,
    required this.activeCalories,
    required this.source,
    this.lastSyncedAt,
    this.createdAt,
    this.updatedAt,
    this.isDistanceEstimated,
    this.isCaloriesEstimated,
    this.calorieEstimateUsesDefaultWeight,
    this.isLocalOnly = false,
  });

  double? get distanceKm {
    final distance = distanceMeters;
    return distance == null ? null : distance / 1000;
  }

  bool get hasSteps => steps > 0;

  bool get hasActivity =>
      steps > 0 || (distanceMeters ?? 0) > 0 || (activeCalories ?? 0) > 0;

  String get formattedSteps {
    return steps.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ' ',
    );
  }
}
