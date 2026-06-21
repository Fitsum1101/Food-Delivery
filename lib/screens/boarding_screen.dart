import 'package:flutter/material.dart';
import 'package:food_delivery/datas/boarding.dart';
import 'package:food_delivery/widgets/boarding_item.dart';
import 'package:food_delivery/widgets/custom_safe_area.dart';

class BoardingScreen extends StatefulWidget {
  const BoardingScreen({super.key});
  @override
  State<BoardingScreen> createState() {
    return _BoardingScreenState();
  }
}

class _BoardingScreenState extends State<BoardingScreen> {
  final controller = PageController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomSafeArea(
        screen: PageView(
          controller: controller,
          children: [
            for (var boar in BoardData)
              BoardingItem(boar: boar, controller: controller),
          ],
        ),
      ),
    );
  }
}
