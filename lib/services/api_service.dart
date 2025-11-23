import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../models/recipe_model.dart';

class ApiService {
  Future<List<Category>> loadCategoriesList() async {
    List<Category> categories = [];

      final detailResponse = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
      );

      if (detailResponse.statusCode == 200) {
        final detailData = json.decode(detailResponse.body);
        final list = (detailData['categories'] as List).cast<Map<String, dynamic>>();
        categories = list.map((e) => Category.fromJson(e)).toList();
      }

    return categories;
  }

  Future<List<Meal>> loadMealsList(String category) async {
    List<Meal> meals = [];

    final detailResponse = await http.get(
      Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/filter.php?c=$category'),
    );

    if (detailResponse.statusCode == 200) {
      final detailData = json.decode(detailResponse.body);
      final list = (detailData['meals'] as List).cast<Map<String, dynamic>>();
      meals = list.map((e) => Meal.fromJson(e)).toList();
    }
    return meals;
  }

  Future<List<Meal>> searchMeals(String query) async {
    List<Meal> meals = [];

    final detailResponse = await http.get(
      Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/search.php?s=$query'),
    );

    if (detailResponse.statusCode == 200) {
      final detailData = json.decode(detailResponse.body);

      if (detailData['meals'] != null) {
        final list = (detailData['meals'] as List).cast<Map<String, dynamic>>();
        meals = list.map((e) => Meal.fromJson(e)).toList();
      }
    }
    return meals;
  }

  Future<Recipe?> fetchRecipe(String id) async{
    try{
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Recipe.fromJson(data['meals'][0]);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<Recipe?> getRandomRecipe() async{
    try{
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Recipe.fromJson(data['meals'][0]);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  }
