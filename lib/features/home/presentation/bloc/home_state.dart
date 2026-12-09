part of 'home_bloc.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  final DailyGoalEntity dailyGoal;
  final HydrationEntity hydration;
  final List<RecentProductEntity> recentProducts;

  const HomeLoaded({
    required this.dailyGoal,
    required this.hydration,
    this.recentProducts = const [],
  });

  HomeLoaded copyWith({
    DailyGoalEntity? dailyGoal,
    HydrationEntity? hydration,
    List<RecentProductEntity>? recentProducts,
  }) {
    return HomeLoaded(
      dailyGoal: dailyGoal ?? this.dailyGoal,
      hydration: hydration ?? this.hydration,
      recentProducts: recentProducts ?? this.recentProducts,
    );
  }
}

final class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});
}
