import 'package:flutter/material.dart';
import 'package:food_delivery/screens/boarding_screen.dart';
import 'package:food_delivery/widgets/custom_save_area.dart';

class WelcomScreen extends StatelessWidget {
  const WelcomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomSafeArea(
        screens: Padding(
          padding: const EdgeInsets.fromLTRB(16, 35, 16, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 35,
            children: [
              Column(
                spacing: 20,
                children: [
                  Image.asset(
                    "assets/images/logo/logo_yellow.png",
                    height: 150,
                  ),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: "YUM",
                          style: TextStyle(
                            color: Color.fromARGB(255, 247, 174, 65),
                          ),
                        ),
                        TextSpan(text: "QUICK"),
                      ],
                    ),
                  ),
                ],
              ),

              Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.",
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),

              Column(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (ctx) => BoardingScreen()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 247, 174, 65),
                      foregroundColor: const Color.fromARGB(255, 247, 41, 0),
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 70,
                      ),

                      side: BorderSide.none,
                    ),
                    child: Text("Log In", style: TextStyle(fontSize: 18)),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (ctx) => BoardingScreen()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.amber[200],
                      foregroundColor: const Color.fromARGB(255, 241, 72, 39),
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 65,
                      ),

                      side: BorderSide.none,
                    ),
                    child: Text("Sign Up", style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Color.fromARGB(255, 241, 72, 39),
    );
  }
}
