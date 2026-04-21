import 'package:flutter/widgets.dart';

class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 8;
  static const double md = 12;
  static const double base = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double pageHorizontal = 20;
  static const double sectionGap = 32;
  static const double cardGap = 12;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: pageHorizontal, vertical: base);
  static const EdgeInsets listItemPadding = EdgeInsets.symmetric(horizontal: base, vertical: md);
  static const EdgeInsets cardPadding = EdgeInsets.all(base);
  static const EdgeInsets cardPaddingLg = EdgeInsets.all(xl);
  static const EdgeInsets sectionPadding = EdgeInsets.symmetric(horizontal: pageHorizontal, vertical: sectionGap);
}
