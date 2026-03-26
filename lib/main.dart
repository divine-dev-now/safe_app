import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(SafeHerApp());
}

class SafeHerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeHer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.purple,
      ),
      home: SplashScreen(),
    );
  }
}