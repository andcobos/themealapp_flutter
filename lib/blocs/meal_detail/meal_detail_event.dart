abstract class MealDetailEvent {}

class FetchMealDetail extends MealDetailEvent {
  final String mealId;
  FetchMealDetail(this.mealId);
}
