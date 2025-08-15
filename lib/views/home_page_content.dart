import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movie_catalog/viewmodels/movie_viewmodel.dart';
import 'package:movie_catalog/views/widgets/movie_card.dart';
import 'package:movie_catalog/views/movie_detail_page.dart'; // Import the new detail page

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MovieViewModel>(
      builder: (context, viewModel, child) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Search Bar Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Container(
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF382929),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 16.0, right: 8.0),
                        child: Icon(Icons.search, color: Color(0xFFB89E9E), size: 20),
                      ),
                      Expanded(
                        child: TextField(
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                          decoration: InputDecoration(
                            hintText: 'Search movies',
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            isDense: true,
                          ),
                          onChanged: (text) {
                            viewModel.updateSearchQuery(text); // This already filters movies
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Featured Movies Section (Horizontal Scroll)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0.0),
                child: SizedBox(
                  height: 360,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
                    child: Row(
                      children: [
                        ...viewModel.featuredMovies.map((movie) => Padding(
                          padding: const EdgeInsets.only(right: 12.0),
                          child: MovieCard(
                            imageUrl: movie.imageUrl,
                            title: movie.title,
                            width: 240,
                            height: 320,
                            showRating: false,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MovieDetailPage(movie: movie),
                                ),
                              );
                            },
                          ),
                        )).toList(),
                      ],
                    ),
                  ),
                ),
              ),

              // All Movies Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 12.0),
                child: Text(
                  'All Movies',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                    height: 28 / 22,
                    color: Colors.white,
                  ),
                ),
              ),

              // All Movies Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.0,
                    mainAxisSpacing: 12.0,
                    childAspectRatio: 173 / (231 + 24 + 12),
                  ),
                  itemCount: viewModel.allMovies.length, // Uses filtered list from ViewModel
                  itemBuilder: (context, index) {
                    final movie = viewModel.allMovies[index];
                    return MovieCard(
                      imageUrl: movie.imageUrl,
                      title: movie.title,
                      width: 173,
                      height: 231,
                      showRating: true,
                      onTap: () {
                        viewModel.addMovieToWatchlist(movie); // Example action: add to watchlist on tap
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${movie.title} added to watchlist!')),
                        );
                        Navigator.push( // Navigate to detail page
                          context,
                          MaterialPageRoute(
                            builder: (context) => MovieDetailPage(movie: movie),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}