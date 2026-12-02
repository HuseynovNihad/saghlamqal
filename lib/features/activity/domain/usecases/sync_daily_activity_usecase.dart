import '../entities/activity_entity.dart';
import '../repositories/activity_repository.dart';

class SyncDailyActivityUseCase {
  final ActivityRepository repository;

  const SyncDailyActivityUseCase(this.repository);

  Future<ActivityEntity> call({
    required DateTime date,
    required int steps,
    required double? distanceMeters,
    required double? activeCalories,
    required String source,
    bool? isDistanceEstimated,
    bool? isCaloriesEstimated,
    bool? calorieEstimateUsesDefaultWeight,
  }) {
    if (steps < 0) {
      throw ArgumentError.value(steps, 'steps', 'Steps cannot be negative');
    }

    if (distanceMeters != null &&
        (!distanceMeters.isFinite || distanceMeters < 0)) {
      throw ArgumentError.value(
        distanceMeters,
        'distanceMeters',
        'Distance must be finite and non-negative',
      );
    }

    if (activeCalories != null &&
        (!activeCalories.isFinite || activeCalories < 0)) {
      throw ArgumentError.value(
        activeCalories,
        'activeCalories',
        'Calories must be finite and non-negative',
      );
    }

    if (source != 'apple_health' && source != 'health_connect') {
      throw ArgumentError.value(
        source,
        'source',
        'Unsupported activity source',
      );
    }

    if (distanceMeters == null && isDistanceEstimated == true) {
      throw ArgumentError('Estimated distance requires a distance value');
    }

    if (activeCalories == null && isCaloriesEstimated == true) {
      throw ArgumentError('Estimated calories require a calorie value');
    }

    if (calorieEstimateUsesDefaultWeight == true &&
        (activeCalories == null || isCaloriesEstimated != true)) {
      throw ArgumentError('Default weight requires estimated calories');
    }

    return repository.syncDailyActivity(
      date: date,
      steps: steps,
      distanceMeters: distanceMeters,
      activeCalories: activeCalories,
      source: source,
      isDistanceEstimated: isDistanceEstimated,
      isCaloriesEstimated: isCaloriesEstimated,
      calorieEstimateUsesDefaultWeight: calorieEstimateUsesDefaultWeight,
    );
  }
}
