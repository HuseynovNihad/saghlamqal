part of 'meal_of_the_day_bloc.dart';

enum MealOfTheDayStatus { initial, loading, success, failure }

class MealOfTheDayState extends Equatable {
  final MealOfTheDayStatus status;
  final MealEntity? meal;
  final bool isRefreshing;
  final bool refreshFailed;

  const MealOfTheDayState({
    this.status = MealOfTheDayStatus.initial,
    this.meal,
    this.isRefreshing = false,
    this.refreshFailed = false,
  });

  bool get isLoading => status == MealOfTheDayStatus.loading;

  bool get isSuccess => status == MealOfTheDayStatus.success;

  bool get isFailure => status == MealOfTheDayStatus.failure;

  bool get hasMeal => meal != null;

  MealOfTheDayState copyWith({
    MealOfTheDayStatus? status,
    MealEntity? meal,
    bool? isRefreshing,
    bool? refreshFailed,
  }) {
    return MealOfTheDayState(
      status: status ?? this.status,
      meal: meal ?? this.meal,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      refreshFailed: refreshFailed ?? this.refreshFailed,
    );
  }

  @override
  List<Object?> get props => [status, meal, isRefreshing, refreshFailed];
}
