part of 'all_meals_bloc.dart';

abstract class AllMealsEvent extends Equatable {
  const AllMealsEvent();

  @override
  List<Object?> get props => [];
}

class AllMealsRequested extends AllMealsEvent {
  const AllMealsRequested();
}

class AllMealsSearchChanged extends AllMealsEvent {
  final String query;

  const AllMealsSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}
