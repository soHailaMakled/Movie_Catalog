import 'package:flutter/material.dart';
import 'package:movie_catalog/views/movie_catalog_home_page.dart'; // Import the home page view
import 'package:movie_catalog/utils/app_theme.dart';
import 'package:movie_catalog/views/splash_screen.dart'; // Import the custom theme

class MovieCatalogApp extends StatelessWidget {
  const MovieCatalogApp({super.key, required SplashScreen homeWidget});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Catalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme, // Use the custom dark theme
      home: const MovieCatalogHomePage(),
    );
  }
}