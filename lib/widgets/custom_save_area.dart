import 'package:flutter/material.dart';

class CustomSafeArea extends StatelessWidget {
  const CustomSafeArea({super.key, required this.screens});

  final Widget screens;

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: screens);
  }
}
