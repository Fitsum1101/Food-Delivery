import 'package:food_delivery/models/boarding.dart';
import 'package:flutter/material.dart';

final List<Boarding> BoardData = [
  Boarding(
    "Order for Food",
    "Lorem ipsum dolor sit amet, conse ctetur  adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.",
    "Next",
    Icons.food_bank_outlined,
    "assets/images/board/start.png",
    BStep.first,
  ),
  Boarding(
    "Easy Payment",
    "Lorem ipsum dolor sit amet, conse ctetur  adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.",
    "Next",
    Icons.payment,
    "assets/images/board/secound.png",
    BStep.secound,
  ),
  Boarding(
    "Fast Delivery",
    "Lorem ipsum dolor sit amet, conse ctetur  adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.",
    "Get Started",
    Icons.payment,
    "assets/images/board/last.png",
    BStep.last,
  ),
];
