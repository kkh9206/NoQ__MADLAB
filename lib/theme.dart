import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// This is the variable main.dart is looking for
final ThemeData appBarTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.orange, // A "food/canteen" friendly color
    brightness: Brightness.light,
  ),
  
  // This sets the font for the whole app
  textTheme: GoogleFonts.poppinsTextTheme(),

  appBarTheme: const AppBarTheme(
    centerTitle: true,
    backgroundColor: Colors.orange,
    foregroundColor: Colors.white,
    elevation: 0,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.orange,
      foregroundColor: Colors.white,
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
);