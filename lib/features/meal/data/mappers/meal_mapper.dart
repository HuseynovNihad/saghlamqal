import '../../domain/entities/meal_entity.dart';
import '../models/meal_model.dart';
import 'ingredient_mapper.dart';

class MealMapper {
  const MealMapper._();

  static MealEntity toEntity(MealModel model) {
    return MealEntity(
      id: model.id ?? 0,
      tag: model.tag ?? '',
      title: model.title ?? '',
      imageUrl: model.imageUrl ?? '',
      kcal: model.kcal ?? 0,
      timeMinutes: model.timeMinutes ?? 0,
      description: model.description ?? '',
      protein: model.protein ?? 0,
      carbs: model.carbs ?? 0,
      fat: model.fat ?? 0,
      ingredients:
          model.ingredients?.map(IngredientMapper.toEntity).toList() ?? [],
      steps: model.steps ?? [],
      servings: model.servings ?? 0,
    );
  }

  static MealModel toModel(MealEntity entity) {
    return MealModel(
      id: entity.id,
      tag: entity.tag,
      title: entity.title,
      imageUrl: entity.imageUrl,
      kcal: entity.kcal,
      timeMinutes: entity.timeMinutes,
      description: entity.description,
      protein: entity.protein,
      carbs: entity.carbs,
      fat: entity.fat,
      ingredients: entity.ingredients.map(IngredientMapper.toModel).toList(),
      steps: entity.steps,
      servings: entity.servings,
    );
  }
}
