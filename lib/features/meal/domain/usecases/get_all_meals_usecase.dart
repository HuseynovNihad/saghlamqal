import '../entities/meal_entity.dart';
import '../repositories/meal_repository.dart';

class GetAllMeals {
  final MealRepository _repository;

  const GetAllMeals(this._repository);

  Future<List<MealEntity>> call() {
    return _repository.getAllMeals();
  }
}
