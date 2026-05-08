import 'package:flutter/material.dart';
import 'package:moaafer/onboarding_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'معافر',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5552F2)),
        useMaterial3: true,
      ),
      home: const OnboardingPage(),
    );
  }
}
