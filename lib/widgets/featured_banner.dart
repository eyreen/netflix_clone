// Import Flutter widgets
import 'package:flutter/material.dart';
// Import Movie model
import '../models/movie.dart';
// Import detail screen
import '../screens/movie_detail_screen.dart';

// WHAT IT DOES: Creates the large featured movie banner at the top of home screen
// This is the big hero image that takes up most of the screen (like Netflix's main banner)
class FeaturedBanner extends StatelessWidget {
  // WHAT IT DOES: The movie to feature in this banner
  final Movie movie;

  const FeaturedBanner({
    Key? key,
    required this.movie,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TERM: MediaQuery - Gets information about the device screen (size, orientation, etc.)
    // TERM: .of(context).size - Gets the screen width and height
    final size = MediaQuery.of(context).size;
    // WHAT IT DOES: Banner height is 60% of screen height (0.6 = 60%)
    final bannerHeight = size.height * 0.6;

    // TERM: GestureDetector - Detects touches and gestures
    return GestureDetector(
      // When user taps anywhere on banner, open movie details
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      // TERM: Stack - Layers widgets on top of each other (like stacking papers)
      // Here: backdrop image on bottom, gradient in middle, text/buttons on top
      child: Stack(
        children: [
          // LAYER 1: Backdrop image (the large movie poster)
          Hero(
            tag: 'movie-${movie.id}',
            child: Container(
              height: bannerHeight,
              // TERM: decoration - Visual styling (background, borders, shadows, etc.)
              decoration: BoxDecoration(
                // TERM: DecorationImage - Displays an image as background
                image: DecorationImage(
                  // TERM: NetworkImage - Loads image from a URL
                  image: NetworkImage(movie.backdropUrl),
                  // TERM: BoxFit.cover - Fill entire space, crop if necessary
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // LAYER 2: Gradient overlay (makes bottom darker so text is readable)
          Container(
            height: bannerHeight,
            decoration: BoxDecoration(
              // TERM: LinearGradient - Color transition from one color to another
              // WHAT IT DOES: Fade from transparent (top) to black (bottom)
              gradient: LinearGradient(
                begin: Alignment.topCenter,     // Start at top
                end: Alignment.bottomCenter,    // End at bottom
                // TERM: colors - The colors to transition between
                colors: [
                  Colors.transparent,                // Top: fully transparent (see image)
                  Colors.black.withOpacity(0.3),     // 30% black
                  Colors.black.withOpacity(0.8),     // 80% black
                  Colors.black,                      // Bottom: fully black
                ],
                // TERM: stops - Where each color starts (0.0 = top, 1.0 = bottom)
                // At 0%, transparent; at 50%, 30% black; at 80%, 80% black; at 100%, fully black
                stops: const [0.0, 0.5, 0.8, 1.0],
              ),
            ),
          ),

          // LAYER 3: Content (movie title, genres, buttons)
          // TERM: Positioned - Places widget at specific position within a Stack
          Positioned(
            bottom: 40,  // 40 pixels from bottom
            left: 0,     // Touch left edge
            right: 0,    // Touch right edge (full width)
            child: Column(
              children: [
                // Movie title
                Text(
                  movie.title,
                  style: TextStyle(
                    // TERM: Ternary operator - Larger font on tablets/desktops, smaller on phones
                    fontSize: size.width > 600 ? 48 : 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    // TERM: shadows - Adds shadow effect to make text readable on any background
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.8),  // Dark shadow
                        // TERM: Offset - Position of shadow (x, y)
                        offset: const Offset(2, 2),  // 2 pixels right, 2 pixels down
                        blurRadius: 4,  // How blurry the shadow is
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),  // Small space

                // Display genres (e.g., "Action • Thriller • Sci-Fi")
                Text(
                  // TERM: .take(3) - Get first 3 items from list
                  // TERM: .join(' • ') - Combine list items into one string with " • " between them
                  movie.genres.take(3).join(' • '),
                  style: TextStyle(
                    fontSize: size.width > 600 ? 16 : 14,
                    color: Colors.white70,  // Slightly transparent white
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),  // Space before buttons

                // Action buttons (Play, My List, Info)
                // TERM: Row - Arranges widgets horizontally (left to right)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,  // Center the buttons
                  children: [
                    // Play button (white background)
                    _ActionButton(
                      icon: Icons.play_arrow,
                      label: 'Play',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MovieDetailScreen(movie: movie),
                          ),
                        );
                      },
                      isPrimary: true,  // Makes it white (primary button)
                    ),
                    const SizedBox(width: 12),  // Space between buttons
                    // My List button (semi-transparent background)
                    _ActionButton(
                      icon: Icons.add,
                      label: 'My List',
                      onPressed: () {},  // Empty (doesn't do anything yet)
                      isPrimary: false,  // Makes it semi-transparent
                    ),
                    const SizedBox(width: 12),
                    // Info button (semi-transparent background)
                    _ActionButton(
                      icon: Icons.info_outline,
                      label: 'Info',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MovieDetailScreen(movie: movie),
                          ),
                        );
                      },
                      isPrimary: false,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// TERM: _ (underscore) - Private class, only usable in this file
// WHAT IT DOES: Creates a button with icon and text (Play, My List, Info)
class _ActionButton extends StatelessWidget {
  // TERM: IconData - Represents an icon (like Icons.play_arrow)
  final IconData icon;
  // WHAT IT DOES: Text to show on button ("Play", "My List", "Info")
  final String label;
  // TERM: VoidCallback - A function that takes no parameters and returns nothing
  // WHAT IT DOES: Function to call when button is pressed
  final VoidCallback onPressed;
  // WHAT IT DOES: If true, button is white (primary). If false, button is semi-transparent
  final bool isPrimary;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isPrimary = false,  // Default to false (semi-transparent)
  });

  @override
  Widget build(BuildContext context) {
    // TERM: ElevatedButton.icon - A raised button with both icon and text
    return ElevatedButton.icon(
      onPressed: onPressed,  // Function to call when tapped
      // TERM: icon - The icon part of the button
      icon: Icon(
        icon,
        // TERM: Ternary operator - If primary, black icon. Otherwise, white icon
        color: isPrimary ? Colors.black : Colors.white,
        size: 28,
      ),
      // TERM: label - The text part of the button
      label: Text(
        label,
        style: TextStyle(
          color: isPrimary ? Colors.black : Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      // TERM: style - Visual styling for the button
      style: ElevatedButton.styleFrom(
        // Background color: white if primary, semi-transparent white if not
        backgroundColor: isPrimary ? Colors.white : Colors.white.withOpacity(0.3),
        // TERM: padding - Space inside the button
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        // TERM: shape - Button shape (rounded corners)
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}
