import 'package:flutter/material.dart';

class Responsive {
  static bool isTablet(BuildContext context) => MediaQuery.sizeOf(context).width >= 700;

  static double horizontalPadding(BuildContext context) => isTablet(context) ? 28 : 18;

  static int adaptiveGridCount(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 1100) return 4;
    if (width >= 700) return 3;
    return 2;
  }
}
