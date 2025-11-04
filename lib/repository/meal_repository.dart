import 'package:dio/dio.dart';
import '../core/api_client.dart';
import '../models/category_model.dart';
import '../models/meal_model.dart';

class MealRepository {
  final ApiClient apiClient = ApiClient();

  Future<List<Category>> getCategories() async {
    try {
      final response = await apiClient.dio.get('categories.php');

      if (response.statusCode == 200 && response.data['categories'] != null) {
        final data = response.data['categories'] as List;
        return data.map((json) => Category.fromJson(json)).toList();
      } else {
        throw Exception('Respuesta inválida del servidor');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    try {
      final response = await apiClient.dio.get(
        'filter.php',
        queryParameters: {'c': category},
      );

      if (response.statusCode == 200 && response.data['meals'] != null) {
        final data = response.data['meals'] as List;
        return data.map((json) => Meal.fromJson(json)).toList();
      } else {
        throw Exception('No se encontraron comidas para $category');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<MealDetail> getMealDetail(String id) async {
    try {
      final response = await apiClient.dio.get(
        'lookup.php',
        queryParameters: {'i': id},
      );

      if (response.statusCode == 200 && response.data['meals'] != null) {
        final data = response.data['meals'][0];
        return MealDetail.fromJson(data);
      } else {
        throw Exception('No se encontró detalle para el ID: $id');
      }
    } catch (e) {
      rethrow;
    }
  }
}
