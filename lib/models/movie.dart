class Movie {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String backdropUrl;
  final double rating;
  final int year;
  final String duration;
  final List<String> genres;
  final bool isOriginal;
  final bool isTrending;

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.backdropUrl,
    required this.rating,
    required this.year,
    required this.duration,
    required this.genres,
    this.isOriginal = false,
    this.isTrending = false,
  });
}
