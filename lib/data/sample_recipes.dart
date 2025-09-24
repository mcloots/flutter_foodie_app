import '../models/recipe.dart';

final List<Recipe> recipes = List<Recipe>.generate(
  12,
  (i) => Recipe(
    id: i + 1,
    title: const [
      'Pasta Carbonara',
      'Avocado Toast',
      'Tomato Soup',
      'Veggie Curry',
      'Chicken Teriyaki',
      'Salmon Bowl',
    ][i % 6],
    subtitle: 'Snel, smaakvol en student-proof',
    rating: 3.5 + (i % 4) * 0.5,
    imageUrl: 'https://picsum.photos/seed/food$i/900/600',
    favorite: false,
  ),
);
