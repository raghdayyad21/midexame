class AppApi {
 
  

  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Categories
  static const String categories = '$baseUrl/categories.php';

  // Meals by category (needs the category NAME, e.g. Seafood)
  static const String mealsByCategory = '$baseUrl/filter.php?c=';

  // Meal details (needs the meal ID, e.g. 52772)
  static const String mealDetails = '$baseUrl/lookup.php?i=';

 static String mealsByCategoryUrl(String category) =>
      '$mealsByCategory$category';

 static String mealDetailsUrl(String id) => '$mealDetails$id';

}
