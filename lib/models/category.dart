import 'movie.dart';

class Category {
  final String id;
  final String name;
  final List<Movie> movies;

  Category({
    required this.id,
    required this.name,
    required this.movies,
  });
}
