import 'package:flutter/material.dart';
import 'package:movie_catalog/models/movie.dart'; // Import the Movie model
import 'package:movie_catalog/views/movie_detail_page.dart'; // Import for navigation

class WatchlistItemCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onRemove; // Callback for remove action

  const WatchlistItemCard({
    super.key,
    required this.movie,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      margin: const EdgeInsets.only(bottom: 8.0), // Margin between items
      decoration: const BoxDecoration(
        color: Color(0xFF171212), // Background color as per Figma
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Movie Poster (56x75)
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              movie.imageUrl,
              width: 56,
              height: 75,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 56,
                  height: 75,
                  decoration: BoxDecoration(
                    color: const Color(0xFF382929),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Center(
                    child: Text(
                      'Err',
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 10),
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 16.0), // Gap

          // Movie Title and Year/Rating
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center, // Center vertically
              children: [
                Text(
                  movie.title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    height: 24 / 16,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (movie.year != null || movie.rating != null)
                  Text(
                    '${movie.year ?? ''} · ${movie.rating?.toStringAsFixed(1) ?? ''}', // Display year and rating
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      height: 21 / 14,
                      color: const Color(0xFFB89E9E), // Placeholder color
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16.0), // Gap

          // Star / Remove Icon
          IconButton(
            icon: Icon(Icons.star, size: 24, color: Theme.of(context).iconTheme.color), // Star icon
            onPressed: onRemove, // This is a placeholder for a "remove" action
            tooltip: 'Remove from Watchlist',
          ),
        ],
      ),
    );
  }
}