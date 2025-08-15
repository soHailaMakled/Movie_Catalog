import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movie_catalog/viewmodels/movie_viewmodel.dart';
import 'package:movie_catalog/views/widgets/watchlist_item_card.dart';
import 'package:movie_catalog/views/movie_detail_page.dart'; // Import for navigation

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MovieViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.watchlistMovies.isEmpty) {
          return const Center(
            child: Text(
              'Your watchlist is empty!',
              style: TextStyle(color: Colors.white54, fontSize: 18),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          itemCount: viewModel.watchlistMovies.length,
          itemBuilder: (context, index) {
            final movie = viewModel.watchlistMovies[index];
            return GestureDetector( // Make watchlist item tappable
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailPage(movie: movie),
                  ),
                );
              },
              child: WatchlistItemCard(
                movie: movie,
                onRemove: () {
                  viewModel.removeMovieFromWatchlist(movie);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${movie.title} removed from watchlist!')),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}


// lib/views/widgets/movie_card.dart
