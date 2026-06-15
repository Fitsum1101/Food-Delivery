import 'package:flutter/material.dart';
import 'package:food_delivery/datas/boarding.dart';
import 'package:food_delivery/widgets/custom_save_area.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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
        screens: PageView(
          controller: controller,
          children: [
            for (var boar in BoardData)
              Stack(
                children: [
                  Image.asset(
                    boar.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    alignment: Alignment.center,
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: TextButton.icon(
                      style: TextButton.styleFrom(
                        iconColor: Color(0xFFE95322),
                        foregroundColor: Color(0xFFE95322),
                      ),
                      onPressed: () {},
                      label: Text("Skip"),
                      iconAlignment: IconAlignment.end,
                      icon: Icon(Icons.arrow_right),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 328,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                        color: const Color(0xFFFFDECF),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 50,
                        ),
                        child: Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(boar.icon, size: 55, color: Color(0xFFE95322)),
                            Text(
                              boar.title,
                              style: TextStyle(
                                color: Color(0xFFE95322),
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              boar.discription,
                              style: TextStyle(color: Color(0xFF391713)),
                              textAlign: TextAlign.center,
                            ),
                            SmoothPageIndicator(
                              controller: controller,
                              count: BoardData.length,
                              effect: ExpandingDotsEffect(
                                dotColor: Color(0xFFF5CB58),
                                activeDotColor: Color(0xFFE95322),
                                dotHeight:
                                    6, // Makes it look like a thin bar line
                                dotWidth:
                                    16, // Sets the standard width for inactive segments
                                expansionFactor:
                                    3, // Multiplies the active item width (16 * 3 = 48px wide bar)
                                spacing: 8,
                              ),
                            ),
                            OutlinedButton(
                              onPressed: () => controller.nextPage(
                                duration: Duration(microseconds: 300),
                                curve: Curves.easeInOut,
                              ),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Color(0xFFE95322),
                                foregroundColor: Colors.white,
                                side: BorderSide.none,
                                padding: EdgeInsets.symmetric(
                                  vertical: 3,
                                  horizontal: 50,
                                ),
                              ),
                              child: Text(
                                boar.buttonText,
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
