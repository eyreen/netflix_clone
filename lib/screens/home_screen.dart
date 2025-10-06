// Import Flutter widgets
import 'package:flutter/material.dart';
// Import our data models
import '../models/category.dart';
import '../models/movie.dart';
// Import the service that provides movie data
import '../services/movie_service.dart';
// Import custom widgets we built
import '../widgets/featured_banner.dart';
import '../widgets/movie_carousel.dart';

// WHAT IT DOES: This is the main home screen showing featured banner and movie categories
// TERM: StatefulWidget - Can change over time (app bar appears/disappears when scrolling)
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// This class holds all the changing data (state) for the home screen
class _HomeScreenState extends State<HomeScreen> {
  // WHAT IT DOES: Get all movie categories from the service (Trending, Action, Drama, etc.)
  final List<Category> categories = MovieService.getCategories();

  // TERM: late - Variable will be initialized later (before being used)
  // WHAT IT DOES: Stores the movie to show in the big banner at the top
  late final Movie featuredMovie;

  // WHAT IT DOES: Tracks whether to show the solid black app bar or transparent
  bool _showAppBar = false;

  // TERM: ScrollController - Monitors scroll position and events
  // WHAT IT DOES: Listens to scroll events to show/hide app bar
  final ScrollController _scrollController = ScrollController();

  // TERM: initState() - Called once when widget is created (like a constructor)
  // WHAT IT DOES: Set up data and listeners when screen first loads
  @override
  void initState() {
    super.initState();
    // TERM: ! (bang operator) - Tells Dart "I know this isn't null"
    // Get the featured movie to display in banner
    featuredMovie = MovieService.getFeaturedMovie()!;
    // TERM: addListener() - Register a function to be called when something happens
    // Listen for scroll events and call _onScroll function
    _scrollController.addListener(_onScroll);
  }

  // TERM: dispose() - Cleanup method called when widget is removed
  // WHAT IT DOES: Prevents memory leaks by removing listeners and cleaning up controller
  @override
  void dispose() {
    // Stop listening to scroll events
    _scrollController.removeListener(_onScroll);
    // Clean up the scroll controller
    _scrollController.dispose();
    super.dispose();
  }

  // WHAT IT DOES: Called every time user scrolls the page
  // TERM: void - This function doesn't return anything
  void _onScroll() {
    // TERM: .offset - How far the user has scrolled (in pixels)
    // TERM: && - AND operator (both conditions must be true)
    // TERM: ! - NOT operator (negates/flips the boolean value)

    // WHAT IT DOES: If scrolled more than 100 pixels AND app bar is currently hidden
    if (_scrollController.offset > 100 && !_showAppBar) {
      // TERM: setState() - Tells Flutter to rebuild the widget with new data
      setState(() {
        _showAppBar = true;  // Show solid black app bar
      });
    // TERM: else if - Check another condition if the first one was false
    // WHAT IT DOES: If scrolled less than 100 pixels AND app bar is currently showing
    } else if (_scrollController.offset <= 100 && _showAppBar) {
      setState(() {
        _showAppBar = false;  // Hide app bar (make transparent)
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // TERM: Scaffold - Basic screen structure with app bar, body, etc.
    return Scaffold(
      backgroundColor: Colors.black,  // Netflix black background
      // TERM: extendBodyBehindAppBar - Content goes behind the transparent app bar
      extendBodyBehindAppBar: true,
      // TERM: appBar - The top bar of the screen
      appBar: AppBar(
        // TERM: Ternary operator (condition ? ifTrue : ifFalse)
        // WHAT IT DOES: Black if scrolled down, transparent if at top
        backgroundColor: _showAppBar ? Colors.black : Colors.transparent,
        elevation: 0,  // No shadow under app bar
        // TERM: title - Main content in the app bar (usually text, here it's an image)
        title: Image.network(
          'https://upload.wikimedia.org/wikipedia/commons/0/08/Netflix_2015_logo.svg',
          height: 30,
          // TERM: errorBuilder - Function called if image fails to load
          // WHAT IT DOES: Show "NETFLIX" text if logo image fails to load
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'NETFLIX',
              style: TextStyle(
                color: Colors.red,           // Netflix red
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,            // Space between letters
              ),
            );
          },
        ),
        // TERM: actions - Widgets displayed on the right side of app bar
        actions: [
          // Search button
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},  // Empty function (doesn't do anything yet)
          ),
          // Profile/Account button
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      // TERM: body - Main content area of the screen
      // TERM: CustomScrollView - Advanced scrolling widget that can handle complex layouts
      body: CustomScrollView(
        controller: _scrollController,  // Connect scroll controller to detect scrolling
        // TERM: slivers - Special widgets that work with CustomScrollView
        // Think of slivers as flexible building blocks that expand/contract when scrolling
        slivers: [
          // TERM: SliverToBoxAdapter - Wraps a regular widget to work with CustomScrollView
          // WHAT IT DOES: Display the large featured movie banner at the top
          SliverToBoxAdapter(
            child: FeaturedBanner(movie: featuredMovie),
          ),

          // TERM: ... (spread operator) - Unpacks a list into individual items
          // TERM: .map() - Transforms each item in a list
          // WHAT IT DOES: Create a movie carousel for each category
          ...categories.map((category) {
            // Skip empty categories
            if (category.movies.isEmpty) return const SliverToBoxAdapter();

            // Create a carousel for this category
            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),  // Space below each carousel
                child: MovieCarousel(
                  title: category.name,      // Category name (e.g., "Trending Now")
                  movies: category.movies,   // Movies in this category
                ),
              ),
            );
          }).toList(),  // Convert map result to a list

          // WHAT IT DOES: Add empty space at the bottom so content doesn't get cut off
          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],
      ),
    );
  }
}
