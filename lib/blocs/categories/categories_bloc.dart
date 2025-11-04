import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/meal_repository.dart';
import 'categories_event.dart';
import 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final MealRepository repository;
  CategoriesBloc(this.repository) : super(CategoriesInitial()) {
    on<FetchCategories>((event, emit) async {
      emit(CategoriesLoading());
      try {
        final categories = await repository.getCategories();
        emit(CategoriesLoaded(categories));
      } catch (e) {
        emit(CategoriesError("Error al cargar categorías."));
      }
    });
  }
}
