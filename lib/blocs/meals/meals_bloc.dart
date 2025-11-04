import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/meal_repository.dart';
import 'meals_event.dart';
import 'meals_state.dart';

class MealsBloc extends Bloc<MealsEvent, MealsState> {
  final MealRepository repository;

  MealsBloc(this.repository) : super(MealsInitial()) {
    on<FetchMealsByCategory>((event, emit) async {
      emit(MealsLoading());
      try {
        final meals = await repository.getMealsByCategory(event.category);
        emit(MealsLoaded(meals));
      } catch (e) {
        emit(MealsError("Ocurrió un error al cargar las recetas. Por favor, intenta de nuevo."));
      }
    });
  }
}
