import '../entities/meal_entity.dart';

abstract class MealRepository {
  Future<MealEntity> getMealOfTheDay();

  Future<List<MealEntity>> getAllMeals();
}
