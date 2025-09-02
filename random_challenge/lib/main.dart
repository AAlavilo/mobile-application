import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const RandomChallengeApp());
}

class RandomChallengeApp extends StatelessWidget {
  const RandomChallengeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Random Challenge App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}
