import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: const MaterialColor(0xFF171212, <int, Color>{
        50: Color(0xFFE4E3E3),
        100: Color(0xFFBDBDBD),
        200: Color(0xFF909090),
        300: Color(0xFF636363),
        400: Color(0xFF424242),
        500: Color(0xFF171212), // Primary dark background
        600: Color(0xFF140F0F),
        700: Color(0xFF100B0B),
        800: Color(0xFF0C0707),
        900: Color(0xFF060303),
      }),
    ).copyWith(
      secondary: const Color(0xFF261C1C), // Secondary dark for bottom nav
    ),
    scaffoldBackgroundColor: const Color(0xFF171212), // Background for the whole scaffold
    textTheme: const TextTheme(
      // Ensure fontFamily points to your local font asset
      bodyLarge: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
      bodyMedium: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
      titleLarge: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
      titleMedium: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
      titleSmall: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
      displayLarge: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
      displayMedium: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
      displaySmall: TextStyle(fontFamily: 'Plus Jakarta Sans', color: Colors.white),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF171212),
      elevation: 0,
      toolbarHeight: 72,
      titleTextStyle: TextStyle(
        fontFamily: 'Plus Jakarta Sans',
        fontWeight: FontWeight.w700,
        fontSize: 18,
        height: 23 / 18,
        color: Colors.white,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        fontFamily: 'Plus Jakarta Sans',
        fontWeight: FontWeight.w400,
        fontSize: 16,
        height: 24 / 16,
        color: const Color(0xFFB89E9E),
      ),
    ),
    iconTheme: const IconThemeData(
      color: Color(0xFFF7CB1A),
    ),
    useMaterial3: true,
  );
}