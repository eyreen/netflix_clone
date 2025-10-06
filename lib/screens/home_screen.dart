import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../widgets/featured_banner.dart';
import '../widgets/movie_carousel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Category> categories = MovieService.getCategories();
  late final Movie featuredMovie;
  bool _showAppBar = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    featuredMovie = MovieService.getFeaturedMovie()!;
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Show app bar when scrolled down
    if (_scrollController.offset > 100 && !_showAppBar) {
      setState(() {
        _showAppBar = true;
      });
    } else if (_scrollController.offset <= 100 && _showAppBar) {
      setState(() {
        _showAppBar = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: _showAppBar ? Colors.black : Colors.transparent,
        elevation: 0,
        title: Image.network(
          'https://upload.wikimedia.org/wikipedia/commons/0/08/Netflix_2015_logo.svg',
          height: 30,
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'NETFLIX',
              style: TextStyle(
                color: Colors.red,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Featured banner
          SliverToBoxAdapter(
            child: FeaturedBanner(movie: featuredMovie),
          ),

          // Category carousels
          ...categories.map((category) {
            if (category.movies.isEmpty) return const SliverToBoxAdapter();

            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: MovieCarousel(
                  title: category.name,
                  movies: category.movies,
                ),
              ),
            );
          }).toList(),

          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],
      ),
    );
  }
}
