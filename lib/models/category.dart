// WHAT IT DOES: Import the Movie class so we can use it here
import 'movie.dart';

// TERM: Model/Data Class - Defines what data a Category object contains
// WHAT IT DOES: This class represents a row/category of movies (like "Trending Now", "Action Movies")
// Think of it like a shelf in a library that groups similar movies together
class Category {
  // WHAT IT DOES: A unique identifier for this category (like "category_123")
  final String id;

  // WHAT IT DOES: The display name of the category (e.g., "Trending Now", "Top 10 in Malaysia")
  final String name;

  // TERM: List<Movie> - A list (array) that holds multiple Movie objects
  // WHAT IT DOES: All the movies that belong to this category
  final List<Movie> movies;

  // TERM: Constructor - Special function that creates a new Category object
  Category({
    required this.id,
    required this.name,
    required this.movies,
  });
}

// EXAMPLE OF CREATING A CATEGORY:
// Category myCategory = Category(
//   id: 'trending',
//   name: 'Trending Now',
//   movies: [movie1, movie2, movie3],  // List of Movie objects
// );
//
// HOW NETFLIX USES CATEGORIES:
// - "Trending Now" - Shows popular movies right now
// - "Continue Watching" - Shows movies you started watching
// - "Action Movies" - Shows all action genre movies
// - "Netflix Originals" - Shows Netflix-produced content
