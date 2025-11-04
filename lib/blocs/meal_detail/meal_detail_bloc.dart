import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/meal_repository.dart';
import 'meal_detail_event.dart';
import 'meal_detail_state.dart';

class MealDetailBloc extends Bloc<MealDetailEvent, MealDetailState> {
  final MealRepository repository;

  MealDetailBloc(this.repository) : super(MealDetailInitial()) {
    on<FetchMealDetail>((event, emit) async {
      emit(MealDetailLoading());
      try {
        final meal = await repository.getMealDetail(event.mealId);
        emit(MealDetailLoaded(meal));
      } catch (e) {
        emit(MealDetailError("Ocurrió un error al cargar los detalles."));
      }
    });
  }
}
