import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() {
  runApp(const CarMarketApp());
}

class CarMarketApp extends StatelessWidget {
  const CarMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CarMarket Learning App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const HomeScreen(),
    );
  }
}
