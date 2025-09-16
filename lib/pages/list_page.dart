import 'package:flutter/material.dart';

import '../data/sample_recipes.dart';
import '../widgets/recipe_card.dart';
import 'highlight_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Foodie - Lijst')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: recipes.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final recipe = recipes[i];
          return RecipeCard(
            recipe: recipes[i],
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
