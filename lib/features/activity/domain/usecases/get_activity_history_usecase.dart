import '../entities/activity_entity.dart';
import '../repositories/activity_repository.dart';

class GetActivityHistoryUseCase {
  final ActivityRepository repository;

  const GetActivityHistoryUseCase(this.repository);

  Future<List<ActivityEntity>> call({
    required DateTime from,
    required DateTime to,
  }) {
    final fromDay = DateTime(from.year, from.month, from.day);
    final toDay = DateTime(to.year, to.month, to.day);

    if (fromDay.isAfter(toDay)) {
      throw ArgumentError('Start date cannot be after end date');
    }

    return repository.getActivityHistory(from: fromDay, to: toDay);
  }
}
