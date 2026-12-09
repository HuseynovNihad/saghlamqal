import 'package:get_it/get_it.dart';
import 'package:kalori_tracker/features/profile/profile_di.dart';
import 'package:kalori_tracker/features/profile/domain/usecases/get_patient_profile_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/activity/activity_di.dart';
import '../../features/ai_photo_scan/photo_scan_di.dart';
import '../../features/auth/auth_di.dart';
import '../../features/dietitian_invites/dietitian_invites_di.dart';
import '../../features/dietitians/dietitians_di.dart';
import '../../features/favorites/favorite_di.dart';
import '../../features/home/home_di.dart';
import '../../features/meal/meal_di.dart';
import '../../features/scan/scan_di.dart';
import '../../features/water_reminder/data/services/water_reminder_service.dart';
import '../../features/water_reminder/water_reminder_di.dart';

import '../localization/locale_cubit.dart';
import '../localization/locale_repository.dart';
import '../network/network_manager.dart';
import '../storage/onboarding_storage.dart';
import '../storage/token_storage.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final prefs = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  sl.registerLazySingleton<TokenStorage>(
    () => TokenStorage(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<OnboardingStorage>(
    () => OnboardingStorage(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<LocaleRepository>(
    () => LocaleRepository(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<NetworkManager>(() => NetworkManager());

  await initAuth(sl);

  await initHome(sl);

  await initMeal(sl);

  await initProfile(sl);

  await initActivity(
    sl,
    weightKgProvider: () async {
      final profile = await sl<GetPatientProfileUseCase>()().timeout(
        const Duration(seconds: 5),
      );

      return profile.currentWeight;
    },
  );

  await initScan(sl);

  await initFavorites(sl);

  await initPhotoScan(sl);

  await initWaterReminder(sl);

  sl.registerLazySingleton<LocaleCubit>(
    () => LocaleCubit(
      sl<LocaleRepository>(),
      onLanguageChanged: () {
        return sl<WaterReminderService>().rescheduleForCurrentLanguage();
      },
    ),
  );

  await initDietitianInvites(sl);

  await initDietitians(sl);
}
