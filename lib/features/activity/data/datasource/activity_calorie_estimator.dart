class ActivityCalorieEstimate {
  final double calories;
  final bool usesDefaultWeight;

  const ActivityCalorieEstimate({
    required this.calories,
    required this.usesDefaultWeight,
  });
}

class ActivityCalorieEstimator {
  const ActivityCalorieEstimator();

  static const double defaultWeightKg = 70.0;
  static const double stepLengthMeters = 0.70;
  static const double netWalkingKcalPerKgPerKm = 0.50;

  double estimateDistanceMeters(int steps) =>
      steps > 0 ? steps * stepLengthMeters : 0.0;

  ActivityCalorieEstimate? estimate({
    required int steps,
    required double? distanceMeters,
    double? weightKg,
  }) {
    if (steps <= 0) return null;

    final validWeight = weightKg != null && weightKg.isFinite && weightKg > 0;
    final weight = validWeight ? weightKg : defaultWeightKg;
    final distance =
        distanceMeters != null && distanceMeters.isFinite && distanceMeters > 0
        ? distanceMeters
        : estimateDistanceMeters(steps);
    final calories = (distance / 1000) * weight * netWalkingKcalPerKgPerKm;
    if (!calories.isFinite || calories < 0) return null;

    return ActivityCalorieEstimate(
      calories: calories,
      usesDefaultWeight: !validWeight,
    );
  }
}
