import '../../features/meal/domain/entities/meal_entity.dart';

class RecipeRouteExtra {
  final MealEntity meal;
  final bool isMealOfTheDay;

  const RecipeRouteExtra({required this.meal, this.isMealOfTheDay = false});
}
