import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/meal_detail/meal_detail_bloc.dart';
import '../blocs/meal_detail/meal_detail_event.dart';
import '../blocs/meal_detail/meal_detail_state.dart';
import '../repository/meal_repository.dart';

class MealDetailScreen extends StatelessWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MealDetailBloc(MealRepository())..add(FetchMealDetail(mealId)),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text("Meal Detail"),
        ),
        body: BlocBuilder<MealDetailBloc, MealDetailState>(
          builder: (context, state) {
            if (state is MealDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is MealDetailLoaded) {
              final meal = state.meal;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 👇 Imagen del platillo
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        meal.thumbnail,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 220,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            height: 220,
                            alignment: Alignment.center,
                            color: Colors.grey.shade200,
                            child: const CircularProgressIndicator(),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, size: 100, color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Título
                    Text(
                      meal.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Chips de tags
                    Wrap(
                      spacing: 8,
                      children: meal.tags
                          .map((tag) => Chip(
                                label: Text(tag),
                                backgroundColor: Colors.orange.shade100,
                              ))
                          .toList(),
                    ),

                    const SizedBox(height: 16),

                    // Ingredientes
                    const Text(
                      "Ingredientes",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ...meal.ingredients.map(
                      (i) => CheckboxListTile(
                        value: false,
                        onChanged: (_) {},
                        title: Text(i),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Instrucciones
                    const Text(
                      "Instrucciones",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    _buildInstructions(meal.instructions),

                    const SizedBox(height: 24),

                    // Botón Guardar
                    Center(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.star_border),
                        label: const Text("Guardar"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is MealDetailError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildInstructions(String instructions) {
    final steps =
        instructions.split(RegExp(r'\.\s+')).where((s) => s.isNotEmpty).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length, (index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: Colors.orange.shade100,
                radius: 12,
                child: Text(
                  "${index + 1}",
                  style: const TextStyle(color: Colors.deepOrange, fontSize: 12),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(steps[index])),
            ],
          ),
        );
      }),
    );
  }
}
