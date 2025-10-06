// WHAT IT DOES: Import our data models
import '../models/movie.dart';
import '../models/category.dart';

// WHAT IT DOES: This service provides all the movie/show data to the app
// TERM: Service - A class that provides data or functionality to other parts of the app
// In a real Netflix app, this would fetch data from Netflix's servers
// Here we use mock/fake data for testing
class MovieService {
  // TERM: static - Belongs to the class itself, accessible without creating an instance
  // TERM: final - Can't reassign the list (but can modify contents)
  // TERM: _ (underscore) - Makes this variable private (only usable in this file)
  // WHAT IT DOES: Stores all movies in the app (like a mini database)
  static final List<Movie> _allMovies = [
    // WHAT IT DOES: These are movies marked as "trending" (currently popular)
    Movie(
      id: '1',
      title: 'Stranger Things',
      description: 'When a young boy disappears, his mother, a police chief and his friends must confront terrifying supernatural forces in order to get him back.',
      // TERM: picsum.photos - Free service that generates random placeholder images
      // seed/movie1 ensures the same image every time for this movie
      thumbnailUrl: 'https://picsum.photos/seed/movie1/300/450',     // Small poster (300x450 pixels)
      backdropUrl: 'https://picsum.photos/seed/movie1backdrop/800/450',  // Large banner (800x450 pixels)
      rating: 8.7,
      year: 2023,
      duration: '51m',           // 51 minutes per episode
      genres: ['Sci-Fi', 'Horror', 'Drama'],
      isTrending: true,          // Shows up in "Trending Now" section
    ),
    Movie(
      id: '2',
      title: 'The Crown',
      description: 'Follows the political rivalries and romance of Queen Elizabeth II\'s reign and the events that shaped the second half of the 20th century.',
      thumbnailUrl: 'https://picsum.photos/seed/movie2/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie2backdrop/800/450',
      rating: 8.6,
      year: 2023,
      duration: '58m',
      genres: ['Drama', 'History'],
      isTrending: true,
    ),
    Movie(
      id: '3',
      title: 'Wednesday',
      description: 'Wednesday Addams attempts to master her emerging psychic ability, thwart a monstrous killing spree and solve the mystery that embroiled her parents.',
      thumbnailUrl: 'https://picsum.photos/seed/movie3/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie3backdrop/800/450',
      rating: 8.2,
      year: 2023,
      duration: '45m',
      genres: ['Comedy', 'Fantasy', 'Mystery'],
      isTrending: true,
    ),
    Movie(
      id: '4',
      title: 'Breaking Bad',
      description: 'A high school chemistry teacher diagnosed with terminal cancer turns to cooking methamphetamine to secure his family\'s future.',
      thumbnailUrl: 'https://picsum.photos/seed/movie4/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie4backdrop/800/450',
      rating: 9.5,
      year: 2023,
      duration: '49m',
      genres: ['Crime', 'Drama', 'Thriller'],
      isTrending: true,
    ),
    Movie(
      id: '5',
      title: 'The Witcher',
      description: 'Geralt of Rivia, a solitary monster hunter, struggles to find his place in a world where people often prove more wicked than beasts.',
      thumbnailUrl: 'https://picsum.photos/seed/movie5/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie5backdrop/800/450',
      rating: 8.0,
      year: 2023,
      duration: '60m',
      genres: ['Action', 'Adventure', 'Fantasy'],
      isTrending: true,
    ),

    // Netflix Originals
    Movie(
      id: '6',
      title: 'Dark',
      description: 'A family saga with a supernatural twist, set in a German town where the disappearance of two young children exposes the relationships among four families.',
      thumbnailUrl: 'https://picsum.photos/seed/movie6/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie6backdrop/800/450',
      rating: 8.8,
      year: 2022,
      duration: '60m',
      genres: ['Mystery', 'Sci-Fi', 'Thriller'],
      isOriginal: true,
    ),
    Movie(
      id: '7',
      title: 'Money Heist',
      description: 'An unusual group of robbers attempt to carry out the most perfect robbery in Spanish history - stealing 2.4 billion euros from the Royal Mint of Spain.',
      thumbnailUrl: 'https://picsum.photos/seed/movie7/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie7backdrop/800/450',
      rating: 8.3,
      year: 2023,
      duration: '70m',
      genres: ['Action', 'Crime', 'Mystery'],
      isOriginal: true,
    ),
    Movie(
      id: '8',
      title: 'Ozark',
      description: 'A financial advisor drags his family from Chicago to the Missouri Ozarks, where he must launder money to appease a drug boss.',
      thumbnailUrl: 'https://picsum.photos/seed/movie8/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie8backdrop/800/450',
      rating: 8.5,
      year: 2022,
      duration: '60m',
      genres: ['Crime', 'Drama', 'Thriller'],
      isOriginal: true,
    ),
    Movie(
      id: '9',
      title: 'Black Mirror',
      description: 'An anthology series exploring a twisted, high-tech multiverse where humanity\'s greatest innovations and darkest instincts collide.',
      thumbnailUrl: 'https://picsum.photos/seed/movie9/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie9backdrop/800/450',
      rating: 8.7,
      year: 2023,
      duration: '60m',
      genres: ['Drama', 'Sci-Fi', 'Thriller'],
      isOriginal: true,
    ),
    Movie(
      id: '10',
      title: 'The Umbrella Academy',
      description: 'A dysfunctional family of superheroes comes together to solve the mystery of their father\'s death, the threat of the apocalypse and more.',
      thumbnailUrl: 'https://picsum.photos/seed/movie10/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie10backdrop/800/450',
      rating: 8.0,
      year: 2023,
      duration: '55m',
      genres: ['Action', 'Adventure', 'Comedy'],
      isOriginal: true,
    ),

    // Action Movies
    Movie(
      id: '11',
      title: 'Extraction',
      description: 'A black-market mercenary who has nothing to lose is hired to rescue the kidnapped son of an imprisoned international crime lord.',
      thumbnailUrl: 'https://picsum.photos/seed/movie11/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie11backdrop/800/450',
      rating: 6.7,
      year: 2023,
      duration: '116m',
      genres: ['Action', 'Thriller'],
    ),
    Movie(
      id: '12',
      title: 'The Gray Man',
      description: 'When the CIA\'s most skilled operative, whose true identity is known to none, accidentally uncovers dark agency secrets, a psychopathic former colleague puts a bounty on his head.',
      thumbnailUrl: 'https://picsum.photos/seed/movie12/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie12backdrop/800/450',
      rating: 6.5,
      year: 2023,
      duration: '122m',
      genres: ['Action', 'Thriller'],
    ),
    Movie(
      id: '13',
      title: 'Red Notice',
      description: 'An Interpol agent tracks the world\'s most wanted art thief.',
      thumbnailUrl: 'https://picsum.photos/seed/movie13/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie13backdrop/800/450',
      rating: 6.3,
      year: 2022,
      duration: '118m',
      genres: ['Action', 'Comedy', 'Crime'],
    ),
    Movie(
      id: '14',
      title: 'Army of the Dead',
      description: 'Following a zombie outbreak in Las Vegas, a group of mercenaries take the ultimate gamble, venturing into the quarantine zone to pull off the greatest heist ever attempted.',
      thumbnailUrl: 'https://picsum.photos/seed/movie14/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie14backdrop/800/450',
      rating: 5.8,
      year: 2022,
      duration: '148m',
      genres: ['Action', 'Crime', 'Horror'],
    ),
    Movie(
      id: '15',
      title: '6 Underground',
      description: 'Six individuals from all around the globe, each the very best at what they do, have been chosen to fight for freedom against a ruthless dictator.',
      thumbnailUrl: 'https://picsum.photos/seed/movie15/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie15backdrop/800/450',
      rating: 6.1,
      year: 2022,
      duration: '128m',
      genres: ['Action', 'Thriller'],
    ),

    // Drama
    Movie(
      id: '16',
      title: 'The Queen\'s Gambit',
      description: 'Orphaned at the tender age of nine, prodigious introvert Beth Harmon discovers and masters the game of chess in 1960s USA.',
      thumbnailUrl: 'https://picsum.photos/seed/movie16/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie16backdrop/800/450',
      rating: 8.6,
      year: 2021,
      duration: '60m',
      genres: ['Drama'],
    ),
    Movie(
      id: '17',
      title: 'The Trial of the Chicago 7',
      description: 'The story of 7 people on trial stemming from various charges surrounding the uprising at the 1968 Democratic National Convention.',
      thumbnailUrl: 'https://picsum.photos/seed/movie17/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie17backdrop/800/450',
      rating: 7.7,
      year: 2021,
      duration: '129m',
      genres: ['Drama', 'History', 'Thriller'],
    ),
    Movie(
      id: '18',
      title: 'Marriage Story',
      description: 'Noah Baumbach\'s incisive and compassionate look at a marriage breaking up and a family staying together.',
      thumbnailUrl: 'https://picsum.photos/seed/movie18/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie18backdrop/800/450',
      rating: 7.9,
      year: 2020,
      duration: '137m',
      genres: ['Drama', 'Romance'],
    ),
    Movie(
      id: '19',
      title: 'The Irishman',
      description: 'An aging hitman recalls his time with the mob and the intersecting events with his friend, Jimmy Hoffa, through the 1950-70s.',
      thumbnailUrl: 'https://picsum.photos/seed/movie19/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie19backdrop/800/450',
      rating: 7.8,
      year: 2020,
      duration: '209m',
      genres: ['Biography', 'Crime', 'Drama'],
    ),
    Movie(
      id: '20',
      title: 'Roma',
      description: 'A story that chronicles a year in the life of a middle-class family\'s maid in Mexico City in the early 1970s.',
      thumbnailUrl: 'https://picsum.photos/seed/movie20/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie20backdrop/800/450',
      rating: 7.7,
      year: 2019,
      duration: '135m',
      genres: ['Drama'],
    ),

    // Comedy
    Movie(
      id: '21',
      title: 'Murder Mystery',
      description: 'A New York cop and his wife go on a European vacation to reinvigorate the spark in their marriage, but end up getting framed.',
      thumbnailUrl: 'https://picsum.photos/seed/movie21/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie21backdrop/800/450',
      rating: 6.0,
      year: 2022,
      duration: '97m',
      genres: ['Action', 'Comedy', 'Crime'],
    ),
    Movie(
      id: '22',
      title: 'Glass Onion',
      description: 'Tech billionaire Miles Bron invites his friends for a getaway on his private Greek island.',
      thumbnailUrl: 'https://picsum.photos/seed/movie22/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie22backdrop/800/450',
      rating: 7.2,
      year: 2023,
      duration: '139m',
      genres: ['Comedy', 'Crime', 'Drama'],
    ),
    Movie(
      id: '23',
      title: 'Don\'t Look Up',
      description: 'Two low-level astronomers must go on a giant media tour to warn mankind of an approaching comet that will destroy planet Earth.',
      thumbnailUrl: 'https://picsum.photos/seed/movie23/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie23backdrop/800/450',
      rating: 7.2,
      year: 2022,
      duration: '138m',
      genres: ['Comedy', 'Drama', 'Sci-Fi'],
    ),
    Movie(
      id: '24',
      title: 'The Adam Project',
      description: 'A time-traveling pilot teams up with his younger self and his late father to come to terms with his past while saving the future.',
      thumbnailUrl: 'https://picsum.photos/seed/movie24/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie24backdrop/800/450',
      rating: 6.7,
      year: 2023,
      duration: '106m',
      genres: ['Action', 'Adventure', 'Comedy'],
    ),
    Movie(
      id: '25',
      title: 'The Bubble',
      description: 'A group of actors and actresses stuck inside a pandemic bubble at a hotel attempt to complete a film.',
      thumbnailUrl: 'https://picsum.photos/seed/movie25/300/450',
      backdropUrl: 'https://picsum.photos/seed/movie25backdrop/800/450',
      rating: 4.7,
      year: 2023,
      duration: '126m',
      genres: ['Comedy'],
    ),
  ];

  // WHAT IT DOES: Creates and returns all movie categories (rows) for the home screen
  // TERM: static method - Can call this without creating a MovieService instance
  // TERM: List<Category> - Returns a list of Category objects
  static List<Category> getCategories() {
    return [
      // WHAT IT DOES: Create "Trending Now" category with only trending movies
      Category(
        id: 'trending',
        name: 'Trending Now',
        // TERM: .where() - Filters the list based on a condition
        // TERM: (m) => - Lambda/arrow function (m represents each movie)
        // WHAT IT DOES: Get only movies where isTrending is true
        movies: _allMovies.where((m) => m.isTrending).toList(),
      ),
      // WHAT IT DOES: Create "Netflix Originals" category
      Category(
        id: 'originals',
        name: 'Netflix Originals',
        // Get only movies where isOriginal is true
        movies: _allMovies.where((m) => m.isOriginal).toList(),
      ),
      // WHAT IT DOES: Create "Action & Adventure" category
      Category(
        id: 'action',
        name: 'Action & Adventure',
        // TERM: .contains() - Checks if the list contains a value
        // Get movies where genres list contains 'Action'
        movies: _allMovies.where((m) => m.genres.contains('Action')).toList(),
      ),
      // Get all Drama movies
      Category(
        id: 'drama',
        name: 'Drama',
        movies: _allMovies.where((m) => m.genres.contains('Drama')).toList(),
      ),
      // Get all Comedy movies
      Category(
        id: 'comedy',
        name: 'Comedy',
        movies: _allMovies.where((m) => m.genres.contains('Comedy')).toList(),
      ),
      // WHAT IT DOES: Get movies that are EITHER Sci-Fi OR Fantasy
      Category(
        id: 'scifi',
        name: 'Sci-Fi & Fantasy',
        // TERM: || - OR operator (true if either condition is true)
        movies: _allMovies.where((m) => m.genres.contains('Sci-Fi') || m.genres.contains('Fantasy')).toList(),
      ),
      // Get all Thriller movies
      Category(
        id: 'thriller',
        name: 'Thriller',
        movies: _allMovies.where((m) => m.genres.contains('Thriller')).toList(),
      ),
    ];
  }

  // WHAT IT DOES: Returns the movie to display in the large banner at the top
  // TERM: Movie? - Returns a Movie, or null if no movies exist (? means nullable)
  static Movie? getFeaturedMovie() {
    // TERM: ternary operator (condition ? ifTrue : ifFalse)
    // TERM: .isNotEmpty - Returns true if list has at least one item
    // WHAT IT DOES: Return first movie if list is not empty, otherwise return null
    return _allMovies.isNotEmpty ? _allMovies[0] : null;
  }

  // WHAT IT DOES: Returns all movies in the database
  static List<Movie> getAllMovies() {
    return _allMovies;
  }
}
