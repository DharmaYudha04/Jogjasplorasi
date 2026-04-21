import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class AppTextStyles {
  static const String fontFamily = 'SFPro';
  static const List<String> fontFamilyFallback = ['.SF UI Display', 'SF Pro Display', 'SF Pro Text', 'Roboto'];

  static String get platformFontFamily {
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return '.SF UI Display';
      case TargetPlatform.android:
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return 'Roboto';
    }
  }

  static TextStyle get display => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        height: 1.2,
      );
  static TextStyle get largeTitle => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        height: 1.25,
      );
  static TextStyle get title1 => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.3,
      );
  static TextStyle get title2 => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        height: 1.35,
      );
  static TextStyle get title3 => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
      );
  static TextStyle get sectionHeader => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        height: 1.4,
      );
  static TextStyle get body => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
      );
  static TextStyle get bodyMedium => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 1.5,
      );
  static TextStyle get caption => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.4,
      );
  static TextStyle get micro => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.3,
        height: 1.3,
      );
  static TextStyle get buttonLabel => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      );

  static TextTheme buildTextTheme(TextTheme base, {required Color primaryText, required Color secondaryText}) {
    TextStyle applyFamily(TextStyle style, Color color) {
      return style.copyWith(
        color: color,
        fontFamily: platformFontFamily,
        fontFamilyFallback: fontFamilyFallback,
      );
    }

    return base.copyWith(
      displayLarge: applyFamily(display, primaryText),
      displayMedium: applyFamily(largeTitle, primaryText),
      displaySmall: applyFamily(title1, primaryText),
      headlineLarge: applyFamily(title1, primaryText),
      headlineMedium: applyFamily(title2, primaryText),
      headlineSmall: applyFamily(title3, primaryText),
      titleLarge: applyFamily(title1, primaryText),
      titleMedium: applyFamily(title2, primaryText),
      titleSmall: applyFamily(title3, primaryText),
      bodyLarge: applyFamily(body, primaryText),
      bodyMedium: applyFamily(bodyMedium, primaryText),
      bodySmall: applyFamily(caption, secondaryText),
      labelLarge: applyFamily(buttonLabel, primaryText),
      labelMedium: applyFamily(sectionHeader, secondaryText),
      labelSmall: applyFamily(micro, secondaryText),
    );
  }
}
