import 'package:flutter/material.dart';

enum BStep { first, secound, last }

class Boarding {
  const Boarding(
    this.title,
    this.discription,
    this.buttonText,
    this.icon,
    this.image,
    this.step,
  );

  final String title;
  final String discription;
  final String buttonText;
  final IconData icon;
  final String image;
  final BStep step;
}
