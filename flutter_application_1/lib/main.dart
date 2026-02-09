import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/main_page.dart';

void main() {
  runApp(const FoodAIApp());
}

class FoodAIApp extends StatelessWidget {
  const FoodAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'SF Pro',
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
      ),
      home: const MainPage(),
    );
  }
}
