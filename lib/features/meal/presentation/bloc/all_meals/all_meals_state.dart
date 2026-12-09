part of 'all_meals_bloc.dart';

enum AllMealsStatus { initial, loading, success, failure }

class AllMealsState extends Equatable {
  final AllMealsStatus status;
  final List<MealEntity> meals;
  final String searchQuery;
  final bool isRefreshing;
  final bool refreshFailed;

  const AllMealsState({
    this.status = AllMealsStatus.initial,
    this.meals = const [],
    this.searchQuery = '',
    this.isRefreshing = false,
    this.refreshFailed = false,
  });

  bool get isLoading => status == AllMealsStatus.loading;

  bool get isSuccess => status == AllMealsStatus.success;

  bool get isFailure => status == AllMealsStatus.failure;

  bool get isEmpty => isSuccess && meals.isEmpty;

  bool get hasMeals => meals.isNotEmpty;

  bool get isSearching => searchQuery.trim().isNotEmpty;

  bool get hasNoSearchResults =>
      isSuccess && hasMeals && isSearching && filteredMeals.isEmpty;

  List<MealEntity> get filteredMeals {
    final query = _normalize(searchQuery);

    if (query.isEmpty) {
      return meals;
    }

    return meals
        .where((meal) {
          return _normalize(meal.title).contains(query) ||
              _normalize(meal.tag).contains(query) ||
              _normalize(meal.description).contains(query);
        })
        .toList(growable: false);
  }

  String _normalize(String value) {
    return value
        .replaceAll('İ', 'i')
        .replaceAll('I', 'i')
        .replaceAll('ı', 'i')
        .toLowerCase()
        .trim();
  }

  AllMealsState copyWith({
    AllMealsStatus? status,
    List<MealEntity>? meals,
    String? searchQuery,
    bool? isRefreshing,
    bool? refreshFailed,
  }) {
    return AllMealsState(
      status: status ?? this.status,
      meals: meals ?? this.meals,
      searchQuery: searchQuery ?? this.searchQuery,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      refreshFailed: refreshFailed ?? this.refreshFailed,
    );
  }

  @override
  List<Object?> get props => [
    status,
    meals,
    searchQuery,
    isRefreshing,
    refreshFailed,
  ];
}
