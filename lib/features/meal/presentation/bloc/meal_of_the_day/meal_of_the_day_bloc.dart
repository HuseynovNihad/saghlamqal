import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/meal_entity.dart';
import '../../../domain/usecases/get_meal_of_the_day_usecase.dart';

part 'meal_of_the_day_event.dart';
part 'meal_of_the_day_state.dart';

class MealOfTheDayBloc extends Bloc<MealOfTheDayEvent, MealOfTheDayState> {
  final GetMealOfTheDay _getMealOfTheDay;

  MealOfTheDayBloc(this._getMealOfTheDay) : super(const MealOfTheDayState()) {
    on<MealOfTheDayRequested>(_onMealRequested);
  }

  Future<void> _onMealRequested(
    MealOfTheDayRequested event,
    Emitter<MealOfTheDayState> emit,
  ) async {
    if (state.isLoading || state.isRefreshing) {
      return;
    }

    final isRefresh = state.hasMeal;

    emit(
      state.copyWith(
        status: isRefresh
            ? MealOfTheDayStatus.success
            : MealOfTheDayStatus.loading,
        isRefreshing: isRefresh,
        refreshFailed: false,
      ),
    );

    try {
      final meal = await _getMealOfTheDay();

      if (emit.isDone) return;

      emit(
        state.copyWith(
          status: MealOfTheDayStatus.success,
          meal: meal,
          isRefreshing: false,
          refreshFailed: false,
        ),
      );
    } catch (error, stackTrace) {
      log(
        'Failed to load meal of the day',
        name: 'MealOfTheDayBloc',
        error: error,
        stackTrace: stackTrace,
      );

      if (emit.isDone) return;

      emit(
        state.copyWith(
          status: isRefresh
              ? MealOfTheDayStatus.success
              : MealOfTheDayStatus.failure,
          isRefreshing: false,
          refreshFailed: isRefresh,
        ),
      );
    }
  }
}
