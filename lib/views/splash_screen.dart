import 'package:flutter/material.dart';
import 'dart:async'; // Required for Timer
import 'package:movie_catalog/views/movie_catalog_home_page.dart'; // Import your main home page

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start a timer for 3 seconds
    Timer(const Duration(seconds: 3), () {
      // Navigate to the main home page after the timer
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MovieCatalogHomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF211212), // Background color as per your design
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Your new image-based logo
            Image.asset(
              'assets/images/app_logo.png', // Path to your logo image
              width: 150, // Adjust size as needed
              height: 150,
            ),
            const SizedBox(height: 30),
            // Optional: A loading indicator
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              'Loading Movies...',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
