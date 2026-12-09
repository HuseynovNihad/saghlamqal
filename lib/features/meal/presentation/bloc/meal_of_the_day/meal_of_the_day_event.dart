part of 'meal_of_the_day_bloc.dart';

abstract class MealOfTheDayEvent extends Equatable {
  const MealOfTheDayEvent();

  @override
  List<Object?> get props => [];
}

class MealOfTheDayRequested extends MealOfTheDayEvent {
  const MealOfTheDayRequested();
}
