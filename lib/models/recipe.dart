class Recipe {
  final int id;
  final String title;
  final String subtitle;
  final double rating;
  final String imageUrl;
  final bool favorite;

  const Recipe({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.imageUrl,
    required this.favorite,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      rating: json['rating'],
      imageUrl: json['imageUrl'],
      favorite: json['favorite'],
    );
  }
}
