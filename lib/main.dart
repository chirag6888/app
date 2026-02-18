import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const VyomaApp());
}

class VyomaApp extends StatelessWidget {
  const VyomaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(), // FINAL ENTRY POINT
    );
  }
}
