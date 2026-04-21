import 'package:flutter/material.dart';

class AppShadows {
  static const cardSoft = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const cardElevated = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 32,
      offset: Offset(0, 8),
    ),
  ];

  static const navBar = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 40,
      offset: Offset(0, -4),
    ),
  ];

  static const button = [
    BoxShadow(
      color: Color(0x33007AFF),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static List<BoxShadow> soft(Color color) => cardSoft;
  static List<BoxShadow> floating(Color color) => cardElevated;
  static List<BoxShadow> subtle(Color color) => cardSoft;
  static List<BoxShadow> layered(Color color) => cardElevated;
}
