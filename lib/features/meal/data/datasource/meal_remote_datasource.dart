import '../../../../core/network/endpoints.dart';
import '../../../../core/network/network_manager.dart';
import '../models/meal_model.dart';

abstract class MealRemoteDataSource {
  Future<MealModel> getMealOfTheDay();

  Future<List<MealModel>> getAllMeals();
}

class MealRemoteDataSourceImpl implements MealRemoteDataSource {
  final NetworkManager _networkManager;

  const MealRemoteDataSourceImpl(this._networkManager);

  @override
  Future<MealModel> getMealOfTheDay() async {
    final response = await _networkManager.get<Map<String, dynamic>>(
      Endpoints.getMealOfTheDay,
    );

    final data = response.data;

    if (data == null) {
      throw const FormatException('Invalid meal of the day response');
    }

    return MealModel.fromJson(data);
  }

  @override
  Future<List<MealModel>> getAllMeals() async {
    final response = await _networkManager.get<List<dynamic>>(
      Endpoints.getAllMeals,
    );

    final data = response.data;

    if (data == null) {
      throw const FormatException('Invalid meals response');
    }

    return data
        .map((e) => MealModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
