import 'package:flutter/material.dart';

import '../data/sample_recipes.dart';
import '../widgets/recipe_tile.dart';

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Foodie - Grid')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final crossAxisCount = w < 600
              ? 2
              : w < 900
              ? 3
              : 4;
          final aspect = w >= 900 ? 4 / 5 : 3 / 4;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: aspect,
            ),
            itemCount: recipes.length,
            itemBuilder: (context, i) => GridRecipeTile(recipe: recipes[i]),
          );
        },
      ),
    );
  }
}
