import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final double width;
  final double height;
  final bool showRating;
  final VoidCallback? onTap; // Optional tap callback

  const MovieCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.width,
    required this.height,
    this.showRating = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // Use GestureDetector to make the card tappable
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(bottom: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset( // Changed from Image.network to Image.asset
                    imageUrl,
                    width: width,
                    height: height,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: width,
                        height: height,
                        decoration: BoxDecoration(
                          color: const Color(0xFF382929),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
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
                if (showRating)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Center(
                        child: Icon(Icons.star, size: 16, color: Theme.of(context).iconTheme.color),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 16,
                height: 24 / 16,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}