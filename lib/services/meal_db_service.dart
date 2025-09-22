import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/meal.dart';

class MealDbService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  const MealDbService();

  Future<List<Meal>> fetchRandomSelection() async {
    final Uri url = Uri.parse('$_baseUrl/randomSelection.php');
    final http.Response response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Erreur API TheMealDB: ${response.statusCode}');
    }

    final dynamic decoded = jsonDecode(response.body);
    final List<dynamic>? meals = decoded['meals'] as List<dynamic>?;
    if (meals == null) return <Meal>[];

    return meals
        .map<Meal>((dynamic m) => Meal.fromMealDb(m as Map<String, dynamic>))
        .toList();
  }

  Future<Meal?> fetchRandomMeal() async {
    final Uri url = Uri.parse('$_baseUrl/random.php');
    final http.Response response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Erreur API TheMealDB: ${response.statusCode}');
    }

    final dynamic decoded = jsonDecode(response.body);
    final List<dynamic>? meals = decoded['meals'] as List<dynamic>?;
    if (meals == null || meals.isEmpty) return null;

    return Meal.fromMealDb(meals.first as Map<String, dynamic>);
  }
}
