import 'dart:convert';
import 'package:midexams/constant/app_api.dart';
import 'package:midexams/model/catogrey_model.dart';
import 'package:http/http.dart' as http;
import 'package:midexams/model/meal_details_model.dart';
import 'package:midexams/model/meal_model.dart';

class ApiService {
Future<List<CategoryModel>> getCategories() async {
    var response = await http.get(
      Uri.parse(AppApi.categories),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);

      final List<CategoryModel> categories =
          (jsonData['categories'] as List)
              .map((categoryJson) => CategoryModel.fromJson(categoryJson))
              .toList();

      return categories;
    } else {
      throw Exception('Failed to fetch categories');
    }
  }

  Future<List<MealModel>> getMealsByCategoryName(String categoryName) async {
    var response = await http.get(
      Uri.parse(
        AppApi.mealsByCategoryUrl(Uri.encodeQueryComponent(categoryName)),
      ),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);

      final meals = jsonData['meals'] as List?;
      if (meals == null) return [];

      return meals.map((mealJson) => MealModel.fromJson(mealJson)).toList();
    } else {
      throw Exception('Failed to fetch meals');
    }
  }

   Future<MealDetailsModel> getMealDetails(String id) async {
  var response = await http.get(Uri.parse(AppApi.mealDetailsUrl(id)));

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body);

    final meals = jsonData['meals'] as List?;
    if (meals == null || meals.isEmpty) {
      throw Exception('Meal not found');
    }

    return MealDetailsModel.fromJson(meals.first);
  } else {
    throw Exception('Failed to fetch meal details');
  }
}
}
