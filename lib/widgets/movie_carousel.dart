// Import Flutter widgets
import 'package:flutter/material.dart';
// Import Movie model
import '../models/movie.dart';
// Import detail screen to navigate to
import '../screens/movie_detail_screen.dart';

// WHAT IT DOES: Creates a horizontal scrolling row of movie posters (like Netflix categories)
// TERM: StatelessWidget - Doesn't change once built
class MovieCarousel extends StatelessWidget {
  // WHAT IT DOES: The category name (e.g., "Trending Now", "Action Movies")
  final String title;

  // WHAT IT DOES: List of movies to display in this row
  final List<Movie> movies;

  // TERM: required - These parameters must be provided when creating MovieCarousel
  const MovieCarousel({
    Key? key,
    required this.title,
    required this.movies,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TERM: Column - Arranges widgets vertically (top to bottom)
    return Column(
      // WHAT IT DOES: Align children to the start (left side for English)
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // WHAT IT DOES: Display the category title
        Padding(
          // TERM: EdgeInsets.symmetric - Same padding on opposite sides
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,  // Category name like "Trending Now"
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        // TERM: SizedBox - A box with a fixed size
        SizedBox(
          height: 180,  // Fixed height for all movie posters
          // TERM: ListView.builder - Efficiently creates list items only when visible
          child: ListView.builder(
            // TERM: Axis.horizontal - Scroll left and right (not up and down)
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: movies.length,  // How many items to create
            // TERM: itemBuilder - Function called to build each item
            itemBuilder: (context, index) {
              final movie = movies[index];  // Get movie at this position
              return _MovieCard(movie: movie);  // Create card for this movie
            },
          ),
        ),
      ],
    );
  }
}

// TERM: _ (underscore) - Makes this class private (only usable in this file)
// WHAT IT DOES: Creates one movie poster card in the carousel
class _MovieCard extends StatelessWidget {
  final Movie movie;

  const _MovieCard({required this.movie});

  @override
  Widget build(BuildContext context) {
    // TERM: GestureDetector - Widget that detects touches and gestures
    return GestureDetector(
      // TERM: onTap - Function called when user taps this widget
      onTap: () {
        // TERM: Navigator.push - Navigate to a new screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      // TERM: Container - A box that can contain other widgets
      child: Container(
        width: 120,  // Fixed width for movie poster
        // TERM: margin - Space outside the container
        margin: const EdgeInsets.symmetric(horizontal: 4),
        // TERM: Hero - Creates smooth animation when navigating between screens
        // The same image "flies" from this screen to the detail screen
        child: Hero(
          // TERM: tag - Unique identifier that connects this Hero to another screen's Hero
          tag: 'movie-${movie.id}',
          // TERM: ClipRRect - Clips (cuts) child with rounded corners
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),  // Slightly rounded corners
            // TERM: Image.network - Loads and displays image from a URL
            child: Image.network(
              movie.thumbnailUrl,  // URL of the movie poster
              // TERM: BoxFit.cover - Fill the entire space, crop if necessary
              fit: BoxFit.cover,
              // TERM: errorBuilder - Function called if image fails to load
              // WHAT IT DOES: Show a gray box with movie icon if image doesn't load
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[800],
                  child: const Center(
                    child: Icon(Icons.movie, color: Colors.grey, size: 40),
                  ),
                );
              },
              // TERM: loadingBuilder - Function called while image is loading
              // WHAT IT DOES: Show loading spinner while image downloads
              loadingBuilder: (context, child, loadingProgress) {
                // If loadingProgress is null, image is done loading
                if (loadingProgress == null) return child;
                // While loading, show gray box with red spinner
                return Container(
                  color: Colors.grey[800],
                  child: Center(
                    // TERM: CircularProgressIndicator - Spinning loading circle
                    child: CircularProgressIndicator(
                      // TERM: value - Progress percentage (0.0 to 1.0)
                      // Calculate percentage: bytes loaded / total bytes
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,  // null = indeterminate spinner (spins forever)
                      color: Colors.red,  // Netflix red
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
