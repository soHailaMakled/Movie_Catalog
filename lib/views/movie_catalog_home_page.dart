import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movie_catalog/viewmodels/movie_viewmodel.dart'; // Import the ViewModel
import 'package:movie_catalog/views/home_page_content.dart'; // Import the new home page content
import 'package:movie_catalog/views/watchlist_page.dart'; // Import the new watchlist page

class MovieCatalogHomePage extends StatelessWidget {
  const MovieCatalogHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the ViewModel using Provider
    return Consumer<MovieViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              viewModel.selectedIndex == 0 ? 'Movie Catalog' : 'Watchlist', // Dynamic title
              textAlign: TextAlign.center,
            ),
            centerTitle: true,
            actions: [
              // Show search icon only on the 'Movie Catalog' page (index 0)
              if (viewModel.selectedIndex == 0)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: IconButton(
                    icon: const Icon(Icons.search, color: Colors.white, size: 24),
                    onPressed: () {
                      // This icon can be used to navigate to a dedicated search screen
                      // or simply remain as a visual cue for the search bar below it.
                      // For now, it doesn't trigger a new action as the search bar
                      // is directly visible and functional on the home page.
                    },
                    tooltip: 'Search',
                  ),
                ),
            ],
          ),
          // Use IndexedStack to switch between pages without rebuilding
          body: IndexedStack(
            index: viewModel.selectedIndex,
            children: const [
              HomePageContent(), // Your original movie catalog content
              WatchlistPage(),    // Your new watchlist content
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home, color: viewModel.selectedIndex == 0 ? Colors.white : const Color(0xFFB89E9E)),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bookmark, color: viewModel.selectedIndex == 1 ? Colors.white : const Color(0xFFB89E9E)),
                label: 'Watchlist',
              ),
            ],
            currentIndex: viewModel.selectedIndex,
            selectedItemColor: Colors.white,
            unselectedItemColor: const Color(0xFFB89E9E),
            onTap: viewModel.onItemTapped, // Call ViewModel method
            backgroundColor: const Color(0xFF261C1C),
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: const TextStyle(fontFamily: 'Plus Jakarta Sans', fontSize: 12, fontWeight: FontWeight.w500),
            unselectedLabelStyle: const TextStyle(fontFamily: 'Plus Jakarta Sans', fontSize: 12, fontWeight: FontWeight.w500),
          ),
        );
      },
    );
  }
}