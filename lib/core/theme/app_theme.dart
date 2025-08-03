import 'package:flutter/material.dart';

class AppTheme {
  static const Color neonBlue = Color(0xFF00F3FF);
  static const Color neonPink = Color(0xFFFF00E5);
  static const Color neonPurple = Color(0xFF9D00FF);
  static const Color neonTeal = Color(0xFF00FFD1);

  static ThemeData cyberpunkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: neonBlue,
      scaffoldBackgroundColor: Colors.black,
      fontFamily: 'Orbitron',
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: neonBlue,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'Poppins',
          color: Colors.white,
          fontSize: 16,
        ),
      ),
      iconTheme: const IconThemeData(
        color: neonBlue,
      ),
    );
  }

  static BoxDecoration glassomorphicBox() {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Colors.white.withOpacity(0.1),
          Colors.white.withOpacity(0.05),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: Colors.white.withOpacity(0.2),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: neonBlue.withOpacity(0.1),
          blurRadius: 20,
          spreadRadius: 5,
        ),
      ],
    );
  }
}
