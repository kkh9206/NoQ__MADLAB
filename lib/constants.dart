import 'package:flutter/material.dart';

const String baseUrl = 'http://10.0.2.2:5000';

// NoQ Brand Colors (matching the website)
const Color kBgGreen = Color(0xFFCEEAD6);      // mint green background
const Color kPink = Color(0xFFF8B4C0);          // pink cards
const Color kDarkPurple = Color(0xFF3D1A4B);    // dark purple text/buttons
const Color kLightPink = Color(0xFFFAD4DC);     // light pink background
const Color kFooterDark = Color(0xFF2D1040);    // dark footer
const Color kWhite = Colors.white;

TextStyle kHandwritingLarge = const TextStyle(
  fontFamily: 'Caveat',
  fontSize: 32,
  fontWeight: FontWeight.bold,
  color: kDarkPurple,
);

TextStyle kHandwritingMedium = const TextStyle(
  fontFamily: 'Caveat',
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: kDarkPurple,
);

TextStyle kHandwritingSmall = const TextStyle(
  fontFamily: 'Caveat',
  fontSize: 16,
  color: kDarkPurple,
);

TextStyle kBodyText = const TextStyle(
  fontSize: 14,
  color: kDarkPurple,
);