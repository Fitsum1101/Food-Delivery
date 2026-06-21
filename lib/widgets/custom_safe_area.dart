import 'package:flutter/material.dart';

class CustomSafeArea extends StatelessWidget {
  const CustomSafeArea({super.key, required this.screen});

  final Widget screen;

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: screen);
  }
}
