import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/recipe.dart';

class RecipeApi {
  static String server = 'my-json-server.typicode.com';

  static Future<List<Recipe>> fetchRecipes() async {
    var url = Uri.https(server, '/mcloots/recipes-api/recipes');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((r) => Recipe.fromJson(r)).toList();
    } else {
      throw Exception('Failed to load recipes');
    }
  }
}
