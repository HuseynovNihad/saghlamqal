import 'package:get_it/get_it.dart';

import '../../core/network/network_manager.dart';
import 'data/datasource/meal_remote_datasource.dart';
import 'data/repositories/meal_repository_impl.dart';
import 'domain/repositories/meal_repository.dart';
import 'domain/usecases/get_all_meals_usecase.dart';
import 'domain/usecases/get_meal_of_the_day_usecase.dart';
import 'presentation/bloc/all_meals/all_meals_bloc.dart';
import 'presentation/bloc/meal_of_the_day/meal_of_the_day_bloc.dart';

Future<void> initMeal(GetIt sl) async {
  sl.registerLazySingleton<MealRemoteDataSource>(
    () => MealRemoteDataSourceImpl(sl<NetworkManager>()),
  );

  sl.registerLazySingleton<MealRepository>(
    () => MealRepositoryImpl(sl<MealRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetAllMeals>(
    () => GetAllMeals(sl<MealRepository>()),
  );

  sl.registerLazySingleton<GetMealOfTheDay>(
    () => GetMealOfTheDay(sl<MealRepository>()),
  );

  sl.registerFactory<AllMealsBloc>(() => AllMealsBloc(sl<GetAllMeals>()));

  sl.registerFactory<MealOfTheDayBloc>(
    () => MealOfTheDayBloc(sl<GetMealOfTheDay>()),
  );
}
