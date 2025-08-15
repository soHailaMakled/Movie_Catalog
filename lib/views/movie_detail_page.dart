import 'package:flutter/material.dart';
import 'package:movie_catalog/models/movie.dart'; // Import the Movie model

class MovieDetailPage extends StatelessWidget {
  final Movie movie; // The movie object to display details for

  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF211212), // Background for the detail page
      appBar: AppBar(
        backgroundColor: const Color(0xFF211212), // AppBar background color
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24), // Back button icon
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
          tooltip: 'Back',
        ),
        // No title in the middle for this specific design, but you could add movie.title here
        title: Text(
          movie.title,
          style: Theme.of(context).appBarTheme.titleTextStyle?.copyWith(fontSize: 18),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Movie Poster Section (Depth 2, Frame 1 -> Depth 4, Frame 0)
            Container(
              width: 390, // Fixed width as per design, will adapt to screen width
              height: 320, // Fixed height as per design
              constraints: const BoxConstraints(minHeight: 320),
              decoration: const BoxDecoration(
                color: Color(0xFF211212), // Background color if image fails to load
              ),
              child: Image.asset(
                movie.imageUrl,
                fit: BoxFit.cover, // Cover the container area
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF382929),
                    child: Center(
                      child: Text(
                        'Image Error',
                        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Movie Title Section (Depth 2, Frame 2)
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 12.0), // Padding as per Figma
              child: Text(
                movie.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                  height: 28 / 22,
                  color: Colors.white,
                ),
              ),
            ),

            // Release Date Section (Depth 2, Frame 3)
            if (movie.releaseDate != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 12.0), // Padding as per Figma
                child: Text(
                  'Release Date: ${movie.releaseDate}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    height: 21 / 14,
                    color: const Color(0xFFC79194), // Specific color for release date
                  ),
                ),
              ),

            // Description Section (Depth 2, Frame 4)
            if (movie.description != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 12.0), // Padding as per Figma
                child: Text(
                  movie.description!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    height: 24 / 16,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}