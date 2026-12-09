import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/meal_entity.dart';
import '../../../domain/usecases/get_all_meals_usecase.dart';

part 'all_meals_event.dart';
part 'all_meals_state.dart';

class AllMealsBloc extends Bloc<AllMealsEvent, AllMealsState> {
  final GetAllMeals _getAllMeals;

  AllMealsBloc(this._getAllMeals) : super(const AllMealsState()) {
    on<AllMealsRequested>(_onMealsRequested);
    on<AllMealsSearchChanged>(_onSearchChanged);
  }

  Future<void> _onMealsRequested(
    AllMealsRequested event,
    Emitter<AllMealsState> emit,
  ) async {
    if (state.isLoading || state.isRefreshing) {
      return;
    }

    final isRefresh = state.isSuccess;

    emit(
      state.copyWith(
        status: isRefresh ? AllMealsStatus.success : AllMealsStatus.loading,
        isRefreshing: isRefresh,
        refreshFailed: false,
      ),
    );

    try {
      final meals = await _getAllMeals();

      if (emit.isDone) return;

      emit(
        state.copyWith(
          status: AllMealsStatus.success,
          meals: List<MealEntity>.unmodifiable(meals),
          isRefreshing: false,
          refreshFailed: false,
        ),
      );
    } catch (error, stackTrace) {
      log(
        'Failed to load meals',
        name: 'AllMealsBloc',
        error: error,
        stackTrace: stackTrace,
      );

      if (emit.isDone) return;

      emit(
        state.copyWith(
          status: isRefresh ? AllMealsStatus.success : AllMealsStatus.failure,
          isRefreshing: false,
          refreshFailed: isRefresh,
        ),
      );
    }
  }

  void _onSearchChanged(
    AllMealsSearchChanged event,
    Emitter<AllMealsState> emit,
  ) {
    emit(state.copyWith(searchQuery: event.query));
  }
}
