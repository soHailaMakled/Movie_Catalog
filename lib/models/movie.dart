
class Movie {
  final String title;
  final String imageUrl; // This refers to a local asset path
  final bool isFeatured;
  final int? year; // Year of the movie
  final double? rating; // Rating of the movie
  final String? releaseDate; // New: Release date as a string
  final String? description; // New: Movie description

  Movie({
    required this.title,
    required this.imageUrl,
    this.isFeatured = false,
    this.year,
    this.rating,
    this.releaseDate, // Make optional
    this.description, // Make optional
  });

  // Override equality and hashCode for proper comparison in lists (e.g., watchlist)
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Movie &&
              runtimeType == other.runtimeType &&
              title == other.title &&
              imageUrl == other.imageUrl;

  @override
  int get hashCode => title.hashCode ^ imageUrl.hashCode;
}