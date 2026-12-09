import '../../domain/entities/meal_entity.dart';
import '../../domain/repositories/meal_repository.dart';
import '../datasource/meal_remote_datasource.dart';
import '../mappers/meal_mapper.dart';

class MealRepositoryImpl implements MealRepository {
  final MealRemoteDataSource _remoteDataSource;

  const MealRepositoryImpl(this._remoteDataSource);

  @override
  Future<MealEntity> getMealOfTheDay() async {
    final model = await _remoteDataSource.getMealOfTheDay();

    return MealMapper.toEntity(model);
  }

  @override
  Future<List<MealEntity>> getAllMeals() async {
    final models = await _remoteDataSource.getAllMeals();

    return models.map(MealMapper.toEntity).toList();
  }
}
