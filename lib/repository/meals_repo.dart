import 'package:midexams/model/catogrey_model.dart';
import 'package:midexams/model/meal_model.dart';
import '../service/api_service.dart';

abstract class MealsRepo {
 
  Future<List<MealModel>> getMealsByCategoryId(String id);
}

class MealsRepoImpl implements MealsRepo {
  MealsRepoImpl(this._apiService);

  final ApiService _apiService;

  List<CategoryModel>? _categories;

  Future<List<CategoryModel>> _getCategories() async {
    return _categories ??= await _apiService.getCategories();
  }

  @override
  Future<List<MealModel>> getMealsByCategoryId(String id) async {
    final categories = await _getCategories();

    final category = categories.firstWhere(
      (c) => c.idCategory == id,
      orElse: () => throw Exception('Category not found: $id'),
    );

    return _apiService.getMealsByCategoryName(category.strCategory);
  }
}