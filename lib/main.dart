import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movie_catalog/viewmodels/movie_viewmodel.dart'; // Import the MovieViewModel
import 'package:movie_catalog/views/movie_catalog_app.dart'; // Import the root MovieCatalogApp
import 'package:movie_catalog/views/splash_screen.dart'; // Import the new splash screen

void main() {
  runApp(
    // Provide the MovieViewModel to the widget tree
    ChangeNotifierProvider(
      create: (context) => MovieViewModel(),
      child: const MovieCatalogApp(
        homeWidget: SplashScreen(), // Set SplashScreen as the initial home widget
      ),
    ),
  );
}