// TERM: Model/Data Class - A blueprint that defines what data a Movie object contains
// WHAT IT DOES: This class represents a single movie/show with all its information
// Like a form with fields for movie details (similar to Netflix's database)
class Movie {
  // TERM: final - These properties can't be changed after the movie is created
  // TERM: String - Text data type

  // WHAT IT DOES: A unique identifier for this movie (like "movie_123")
  final String id;

  // WHAT IT DOES: The name of the movie/show (e.g., "Stranger Things")
  final String title;

  // WHAT IT DOES: A short summary of the movie's plot
  final String description;

  // WHAT IT DOES: URL/path to the small poster image (used in carousels)
  // TERM: thumbnail - Small preview image
  final String thumbnailUrl;

  // WHAT IT DOES: URL/path to the large background image (used in detail screen)
  // TERM: backdrop - Large background banner image
  final String backdropUrl;

  // TERM: double - Decimal number data type (can have decimals like 4.5, 8.7)
  // WHAT IT DOES: The movie's rating out of 10 (e.g., 8.5/10)
  final double rating;

  // TERM: int - Integer (whole number) data type
  // WHAT IT DOES: The year the movie was released (e.g., 2023)
  final int year;

  // WHAT IT DOES: How long the movie is (e.g., "2h 15m" or "3 Seasons")
  final String duration;

  // TERM: List<String> - A list (array) of text items
  // WHAT IT DOES: Categories this movie belongs to (e.g., ["Action", "Thriller", "Sci-Fi"])
  final List<String> genres;

  // TERM: bool - Boolean (true or false) data type
  // WHAT IT DOES: Is this a Netflix Original? (shows "N" badge if true)
  final bool isOriginal;

  // WHAT IT DOES: Is this movie currently trending? (shows in trending section if true)
  final bool isTrending;

  // TERM: Constructor - Special function that creates a new Movie object
  // TERM: required - These parameters MUST be provided when creating a Movie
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
    // TERM: Default value - If not provided, defaults to false
    this.isOriginal = false,
    this.isTrending = false,
  });
}

// EXAMPLE OF CREATING A MOVIE:
// Movie myMovie = Movie(
//   id: '1',
//   title: 'Stranger Things',
//   description: 'When a young boy vanishes, a small town uncovers a mystery...',
//   thumbnailUrl: 'https://example.com/poster.jpg',
//   backdropUrl: 'https://example.com/backdrop.jpg',
//   rating: 8.7,
//   year: 2016,
//   duration: '4 Seasons',
//   genres: ['Sci-Fi', 'Horror', 'Drama'],
//   isOriginal: true,
//   isTrending: true,
// );
