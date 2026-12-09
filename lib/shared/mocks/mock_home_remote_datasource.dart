import '../../features/home/data/datasource/home_remote_datasource.dart';
import '../../features/home/data/models/daily_goal_model.dart';
import '../../features/home/data/models/hydration_model.dart';

import '../../features/home/data/models/recent_product_model.dart';
import 'mock_delay.dart';

class MockHomeRemoteDataSource implements HomeRemoteDataSource {
  @override
  Future<DailyGoalModel> getDailyGoal() async {
    await MockDelay.wait();
    return DailyGoalModel(
      id: 'mock-daily-goal-id',
      bmr: 2032,
      tdee: 3150,
      maintainCalories: 3150,
      loseCalories: 2650,
      gainCalories: 3650,
      dailyProtein: 180,
      dailyCarbs: 412,
      dailyFat: 87,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<HydrationModel> getHydration() async {
    await MockDelay.wait();
    return const HydrationModel(
      dailyGoal: 2.5,
      consumed: 1.2,
      remaining: 1.3,
      percentage: 48,
    );
  }

  @override
  Future<HydrationModel> addWater(double amount) async {
    await MockDelay.wait();
    const consumed = 1.2 + 0.25;
    const dailyGoal = 2.5;
    return const HydrationModel(
      dailyGoal: dailyGoal,
      consumed: consumed,
      remaining: dailyGoal - consumed,
      percentage: (consumed / dailyGoal * 100),
    );
  }

  @override
  Future<List<RecentProductModel>> getRecentProducts() async {
    await MockDelay.wait();
    return [
      RecentProductModel(
        id: 'mock-1',
        icon: '🥛',
        name: 'Activia Yogurt',
        calories: 120,
        protein: 5,
        carbs: 10,
        fat: 2,
        vitamins: const {'B12': 0.4, 'D': 1.2},
        advice: const [
          'Probiotiklərlə zəngindir, həzm sisteminə faydalıdır.',
          'Gündəlik pəhrizə asanlıqla daxil edilə bilər.',
        ],
        isFood: true,
        servingSize: 150,
        servingUnit: 'g',
        createdAt: DateTime.now()
            .subtract(const Duration(hours: 2))
            .toIso8601String(),
      ),
      RecentProductModel(
        id: 'mock-2',
        icon: '🍫',
        name: 'Protein Bar',
        calories: 210,
        protein: 20,
        carbs: 15,
        fat: 7,
        vitamins: const {'B6': 0.3},
        advice: const [
          'İdmandan sonra əzələ bərpası üçün əlverişlidir.',
          'Yüksək protein tərkibi tox saxlamağa kömək edir.',
        ],
        isFood: true,
        servingSize: 60,
        servingUnit: 'g',
        createdAt: DateTime.now()
            .subtract(const Duration(hours: 5))
            .toIso8601String(),
      ),
      RecentProductModel(
        id: 'mock-3',
        icon: '🧃',
        name: 'Narıncı Şirə',
        calories: 85,
        protein: 1,
        carbs: 20,
        fat: 0,
        vitamins: const {'C': 50.0},
        advice: const [
          'C vitamini ilə zəngindir, immuniteti gücləndirir.',
          'Şəkər miqdarına görə həddindən artıq istifadə edilməməlidir.',
        ],
        isFood: true,
        servingSize: 250,
        servingUnit: 'ml',
        createdAt: DateTime.now()
            .subtract(const Duration(days: 1))
            .toIso8601String(),
      ),
    ];
  }
}
