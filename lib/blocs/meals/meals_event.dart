abstract class MealsEvent {}

class FetchMealsByCategory extends MealsEvent {
  final String category;
  FetchMealsByCategory(this.category);
}
