
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class MealApi {
  Future<MealDetail> fetchMealDetail(String id) async {
  final url = Uri.parse('$baseUrl/lookup.php?i=$id');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return MealDetail.fromJson(data['meals'][0]);
  } else {
    throw Exception('Failed to load meal');
  }
}
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // 1. Get all food categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List categories = data['categories'] ?? [];

      return categories
          .map((item) => Category.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // 2. Get meals by category
  Future<List<Meal>> fetchMeals(String category) async {
    final url = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeComponent(category)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      return meals.map((item) {
        return Meal(
          id: item['idMeal'] ?? '',
          name: item['strMeal'] ?? '',
          image: item['strMealThumb'] ?? '',
          category: category,
          area: '',
          instructions: '',
          ingredients: [],
        );
      }).toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // 3. Get complete recipe details
  Future<Meal> fetchMealDetails(String id) async {
    final url = Uri.parse('$baseUrl/lookup.php?i=$id');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      if (meals.isEmpty) {
        throw Exception('Recipe not found');
      }

      return Meal.fromJson(meals[0]);
    } else {
      throw Exception('Failed to load recipe details');
    }
  }

  // 4. Search meals by name
  Future<List<Meal>> searchMeals(String name) async {
    final url = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeComponent(name)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      return meals
          .map((item) => Meal.fromJson(item))
          .toList();
    } else {
      throw Exception('Search failed');
    }
  }
}
  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse(
      'https://themealdb.com',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final meals = data['meals'] as List?;
      if (meals == null) {
        return [];
      }
      return meals.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

