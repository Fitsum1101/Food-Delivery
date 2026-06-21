import 'package:flutter/material.dart';
import 'package:food_delivery/screens/boarding_screen.dart';
import 'package:food_delivery/widgets/custom_safe_area.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to the next screen after 3 seconds
    if (!context.mounted) {
      return;
    }
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (ctx) => BoardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 247, 174, 65),
      body: CustomSafeArea(
        screen: Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 100),
          child: Center(
            child: Image.asset("assets/images/logo/logo_red.png", height: 225),
          ),
        ),
      ),
    );
  }
}
