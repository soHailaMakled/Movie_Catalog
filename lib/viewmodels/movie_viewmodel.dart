// lib/viewmodels/movie_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:movie_catalog/models/movie.dart'; // Import the Movie model

class MovieViewModel extends ChangeNotifier {
  List<Movie> _featuredMovies = [];
  List<Movie> _allMovies = [];
  List<Movie> _watchlistMovies = []; // List for watchlist movies
  String _searchQuery = '';
  int _selectedIndex = 0; // 0 for Home, 1 for Watchlist

  MovieViewModel() {
    _loadMovies(); // Load initial movie data
  }

  // Getters to expose data to the View
  List<Movie> get featuredMovies => _featuredMovies;
  List<Movie> get allMovies => _filteredMovies;
  List<Movie> get watchlistMovies => _watchlistMovies; // Getter for watchlist
  int get selectedIndex => _selectedIndex;
  String get searchQuery => _searchQuery;

  // Filtered list of all movies based on search query
  List<Movie> get _filteredMovies {
    if (_searchQuery.isEmpty) {
      return _allMovies;
    } else {
      return _allMovies
          .where((movie) =>
          movie.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
  }

  // Simulate loading movie data (now using local asset paths and including year/rating/description)
  void _loadMovies() {
    // Note: Place your actual image assets in assets/images/ in your project
    _featuredMovies = [
      Movie(title: 'The Silent Echo', imageUrl: 'assets/images/fa3280fbeebaf9e33c6d9eb922425c06d9b06f18.png', isFeatured: true),
      Movie(title: 'Crimson Tide', imageUrl: 'assets/images/e481029fbbe5078cbfd00ebbc43e5e202e8e288f.png', isFeatured: true),
      Movie(title: 'Whispers of the Past', imageUrl: 'assets/images/e16a620e67d251efd21a3720534df7fc6b1875e2.png', isFeatured: true),
      Movie(title: 'Starlight Serenade', imageUrl: 'assets/images/8a3eb1f9df59b0e9685125777a525af22bf3b5d9.png', isFeatured: true),
      Movie(title: 'Shadows of Tomorrow', imageUrl: 'assets/images/2854e146942338543a3a429328e33c0b7db61657.png', isFeatured: true),
    ];

    _allMovies = [
      Movie(
        title: 'The Silent Echo',
        imageUrl: 'assets/images/fa3280fbeebaf9e33c6d9eb922425c06d9b06f18.png',
        year: 2022,
        rating: 7.8,
        releaseDate: '2022-07-15',
        description: 'In a world where dreams and reality intertwine, a young artist discovers a hidden portal to a realm of endless creativity. As she navigates this enchanting landscape, she must confront her deepest fears and unlock the true power of her imagination to save both worlds from a looming darkness.',
      ),
      Movie(
        title: 'Crimson Dawn',
        imageUrl: 'assets/images/e481029fbbe5078cbfd00ebbc43e5e202e8e288f.png',
        year: 2021,
        rating: 8.2,
        releaseDate: '2021-08-20',
        description: 'A gripping tale of survival set in a post-apocalyptic world. A lone warrior must protect the last remaining beacon of hope from relentless adversaries, facing moral dilemmas and personal sacrifices along the way.',
      ),
      Movie(
        title: 'Whispers of Time',
        imageUrl: 'assets/images/df2391c9242cc324a5b70bbdf9f453a05100abff.png',
        year: 2020,
        rating: 7.5,
        releaseDate: '2020-03-10',
        description: 'A time-traveling detective unravels a complex mystery that spans centuries. With each jump, he uncovers more clues but also risks altering the fabric of time itself, leading to unforeseen consequences.',
      ),
      Movie(
        title: 'Starlight Sonata',
        imageUrl: 'assets/images/8a3eb1f9df59b0e9685125777a525af22bf3b5d9.png',
        year: 2019,
        rating: 8.0,
        releaseDate: '2019-11-01',
        description: 'A heartwarming musical journey of a young composer striving to create a masterpiece that can touch the stars. Facing numerous challenges, she finds inspiration in unexpected places and forms deep bonds.',
      ),
      Movie(
        title: 'Shadows of the Future',
        imageUrl: 'assets/images/da5c0eed0ba0306c68637e82cf80d82c12fd43e6 (1).png',
        year: 2018,
        rating: 7.2,
        releaseDate: '2018-06-25',
        description: 'In a dystopian future, a group of rebels fights against an oppressive regime that controls every aspect of life. Their mission: to uncover the truth about their world and spark a revolution for freedom.',
      ),
      Movie(
        title: 'Eternal Flame',
        imageUrl: 'assets/images/a690b8a2830a5e85cd6c4655b3b09e3cba944da0.png',
        year: 2017,
        rating: 7.9,
        releaseDate: '2017-02-14',
        description: 'A timeless romance set against a backdrop of ancient legends and forbidden magic. Two souls are bound by destiny, but dark forces threaten to extinguish their love and plunge the world into darkness.',
      ),
      Movie(
        title: 'Lost Paradise',
        imageUrl: 'assets/images/2126a2bf74f2e2d03f68e1ec775fb6987cf06496.png',
        year: 2016,
        rating: 8.1,
        releaseDate: '2016-09-01',
        description: 'An adventurous expedition discovers a hidden island, believed to be a mythical paradise. But as they explore, they uncover secrets and dangers that challenge their perception of utopia.',
      ),
      Movie(
        title: 'Lost Horizon',
        imageUrl: 'assets/images/69857953700bd3adb74bdc0ba2ee9b9f9be75a01.png',
        year: 2015,
        rating: 7.6,
        releaseDate: '2015-04-12',
        description: 'A group of survivors in a desolate wasteland searches for a fabled sanctuary, a place untouched by the collapse of civilization. Their journey is fraught with peril, but hope pushes them forward.',
      ),
      Movie(
        title: 'Midnight Rendezvous',
        imageUrl: 'assets/images/81363255f4d3bc414974a811037b9d54bc227c58.png',
        year: 2014,
        rating: 7.4,
        releaseDate: '2014-10-31',
        description: 'A thrilling spy drama where a secret agent must complete a high-stakes mission under the cover of darkness. Every move is critical, and a single mistake could lead to global catastrophe.',
      ),
      Movie(
        title: 'Echoes of Silence',
        imageUrl: 'assets/images/8310b23d8baf0e01d8bc29f8cba7792987c54da4.png',
        year: 2013,
        rating: 7.7,
        releaseDate: '2013-01-01',
        description: 'A psychological thriller about a detective haunted by his past, who takes on a case that mirrors his own unsolved trauma. He must confront his demons to catch a cunning culprit.',
      ),
    ];

    // Initialize watchlist with a couple of movies for demonstration
    _watchlistMovies = [
      _allMovies[0], // "The Silent Echo"
      _allMovies[1], // "Crimson Dawn"
      _allMovies[2], // "Whispers of Time"
    ];

    notifyListeners(); // Notify listeners that data has changed
  }

  // Update search query and re-filter movies
  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners(); // Notify listeners to update the UI
  }

  // Handle bottom navigation item tap
  void onItemTapped(int index) {
    _selectedIndex = index;
    notifyListeners(); // Notify listeners to update the UI
  }

  // Add movie to watchlist
  void addMovieToWatchlist(Movie movie) {
    if (!_watchlistMovies.contains(movie)) {
      _watchlistMovies.add(movie);
      notifyListeners();
    }
  }

  // Remove movie from watchlist
  void removeMovieFromWatchlist(Movie movie) {
    _watchlistMovies.remove(movie);
    notifyListeners();
  }

  // Check if movie is in watchlist
  bool isMovieInWatchlist(Movie movie) {
    return _watchlistMovies.contains(movie);
  }
}
