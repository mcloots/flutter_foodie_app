import 'package:flutter/material.dart';
import 'package:foodie_app/apis/recipe_api.dart';
import 'package:foodie_app/models/recipe.dart';

import '../data/sample_recipes.dart';
import '../widgets/recipe_card.dart';
import 'highlight_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  List<Recipe> recipeList = [];
  int count = 0;

  @override
  void initState() {
    super.initState();
    _getRecipes();
  }

  void _getRecipes() {
    RecipeApi.fetchRecipes().then((result) {
      setState(() {
        recipeList = result;
        count = result.length;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Foodie - Lijst')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: count,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final recipe = recipeList[i];
          return RecipeCard(
            recipe: recipe,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HighlightPage(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
