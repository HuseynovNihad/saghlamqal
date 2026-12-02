import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/network/network_manager.dart';

import '../../core/storage/activity_storage.dart';

import 'data/datasource/activity_remote_data_source.dart';
import 'data/datasource/activity_remote_data_source_impl.dart';
import 'data/datasource/activity_health_data_source.dart';
import 'data/datasource/activity_calorie_estimator.dart';
import 'data/datasource/activity_health_data_source_impl.dart';

import 'data/services/activity_sync_service.dart';

import 'data/repositories/activity_repository_impl.dart';
import 'domain/repositories/activity_repository.dart';

import 'domain/usecases/sync_daily_activity_usecase.dart';
import 'domain/usecases/get_today_activity_usecase.dart';
import 'domain/usecases/get_activity_history_usecase.dart';
import 'domain/usecases/get_step_goal_usecase.dart';
import 'domain/usecases/update_step_goal_usecase.dart';

import 'presentation/bloc/activity_bloc.dart';

Future<void> initActivity(
  GetIt sl, {
  Future<double?> Function()? weightKgProvider,
}) async {

  sl.registerLazySingleton<ActivityStorage>(
    () => ActivityStorage(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<ActivityRemoteDataSource>(
    () => ActivityRemoteDataSourceImpl(networkManager: sl<NetworkManager>()),
  );

  sl.registerLazySingleton<ActivityCalorieEstimator>(
    () => const ActivityCalorieEstimator(),
  );

  sl.registerLazySingleton<ActivityHealthDataSource>(
    () => ActivityHealthDataSourceImpl(
      activityStorage: sl<ActivityStorage>(),
      calorieEstimator: sl<ActivityCalorieEstimator>(),
      weightKgProvider: weightKgProvider,
    ),
  );

  sl.registerLazySingleton<ActivityRepository>(
    () => ActivityRepositoryImpl(
      remoteDataSource: sl<ActivityRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<SyncDailyActivityUseCase>(
    () => SyncDailyActivityUseCase(sl<ActivityRepository>()),
  );

  sl.registerLazySingleton<GetTodayActivityUseCase>(
    () => GetTodayActivityUseCase(sl<ActivityRepository>()),
  );

  sl.registerLazySingleton<GetActivityHistoryUseCase>(
    () => GetActivityHistoryUseCase(sl<ActivityRepository>()),
  );

  sl.registerLazySingleton<GetStepGoalUseCase>(
    () => GetStepGoalUseCase(sl<ActivityRepository>()),
  );

  sl.registerLazySingleton<UpdateStepGoalUseCase>(
    () => UpdateStepGoalUseCase(sl<ActivityRepository>()),
  );

  sl.registerLazySingleton<ActivitySyncService>(
    () => ActivitySyncService(
      healthDataSource: sl<ActivityHealthDataSource>(),
      syncDailyActivityUseCase: sl<SyncDailyActivityUseCase>(),
    ),
  );

  sl.registerFactory<ActivityBloc>(
    () => ActivityBloc(
      getTodayActivityUseCase: sl<GetTodayActivityUseCase>(),
      getActivityHistoryUseCase: sl<GetActivityHistoryUseCase>(),
      getStepGoalUseCase: sl<GetStepGoalUseCase>(),
      updateStepGoalUseCase: sl<UpdateStepGoalUseCase>(),
      activitySyncService: sl<ActivitySyncService>(),
    ),
  );
}
