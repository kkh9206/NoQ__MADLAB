import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/student_home_screen.dart';
import 'screens/vendor_login_screen.dart';
import 'screens/student_auth_screen.dart';
import 'screens/login_type_screen.dart'; 
import 'screens/landing_screen.dart';
import 'screens/menu_screen.dart';

void main() {
  runApp(const NoQApp());
}

class NoQApp extends StatelessWidget {
  const NoQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NoQ - Campus Canteen',
      debugShowCheckedModeBanner: false,
      
      // Use the orange theme we built in theme.dart
      theme: appBarTheme, 

      // The screen the app starts on
      home: const StudentLoginScreen(), 

      // This "Map" allows you to switch screens using names like '/student-home'
      routes: {
        '/signup': (context) => const StudentSignupScreen(),
        '/student-login': (context) => const StudentLoginScreen(),
        '/student-home': (context) => const StudentHomeScreen(),
        '/vendor-login': (context) => const VendorLoginScreen(),
        '/menu': (context) => const MenuScreen(),
      },
    );
  }
}