import 'package:flutter/material.dart';
import 'package:food_delivery/screens/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery',
      home: SafeArea(child: const HomeScreen()),
    );
  }
}
