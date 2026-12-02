import '../entities/activity_entity.dart';
import '../repositories/activity_repository.dart';

class SyncDailyActivityUseCase {
  final ActivityRepository repository;

  const SyncDailyActivityUseCase(this.repository);

  Future<ActivityEntity> call({
    required DateTime date,
    required int steps,
    required double distanceMeters,
    required double activeCalories,
    required String source,
  }) {
    if (steps < 0) {
      throw ArgumentError.value(steps, 'steps', 'Steps cannot be negative');
    }

    if (!distanceMeters.isFinite || distanceMeters < 0) {
      throw ArgumentError.value(
        distanceMeters,
        'distanceMeters',
        'Distance must be finite and non-negative',
      );
    }

    if (!activeCalories.isFinite || activeCalories < 0) {
      throw ArgumentError.value(
        activeCalories,
        'activeCalories',
        'Calories must be finite and non-negative',
      );
    }

    if (source.trim().isEmpty) {
      throw ArgumentError.value(
        source,
        'source',
        'Activity source cannot be empty',
      );
    }

    return repository.syncDailyActivity(
      date: date,
      steps: steps,
      distanceMeters: distanceMeters,
      activeCalories: activeCalories,
      source: source,
    );
  }
}
