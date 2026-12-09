import '../entities/meal_entity.dart';
import '../repositories/meal_repository.dart';

class GetMealOfTheDay {
  final MealRepository _repository;

  const GetMealOfTheDay(this._repository);

  Future<MealEntity> call() {
    return _repository.getMealOfTheDay();
  }
}
