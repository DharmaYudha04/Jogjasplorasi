import 'package:flutter/material.dart';

class AppColors {
  // Light mode
  static const backgroundPrimary = Color(0xFFF5F7FB);
  static const backgroundSecondary = Color(0xFFEEF2F7);
  static const surfacePrimary = Color(0xFFFFFFFF);
  static const surfaceGlass = Color(0x26FFFFFF);
  static const surfaceElevated = Color(0xFFF8FAFD);
  static const borderSubtle = Color(0x14000000);
  static const borderGlass = Color(0x2EFFFFFF);
  static const textPrimary = Color(0xFF1C1F26);
  static const textSecondary = Color(0xFF717784);
  static const textMuted = Color(0xFFADB3BF);
  static const accentPrimary = Color(0xFF0A84FF);
  static const accentSecondary = Color(0xFF34C759);
  static const accentWarm = Color(0xFFFF9500);
  static const accentCoral = Color(0xFFFF6B6B);
  static const accentLime = Color(0xFF30D158);
  static const positive = Color(0xFF34C759);
  static const warning = Color(0xFFFF9F0A);
  static const destructive = Color(0xFFFF3B30);

  // Dark mode
  static const darkBackgroundPrimary = Color(0xFF0F1115);
  static const darkBackgroundSecondary = Color(0xFF171A20);
  static const darkSurfacePrimary = Color(0xFF1A1D24);
  static const darkSurfaceGlass = Color(0x1AFFFFFF);
  static const darkSurfaceElevated = Color(0xFF242833);
  static const darkBorderSubtle = Color(0x26FFFFFF);
  static const darkBorderGlass = Color(0x24FFFFFF);
  static const darkTextPrimary = Color(0xFFEAEAF0);
  static const darkTextSecondary = Color(0xFFA6ACBA);
  static const darkTextMuted = Color(0xFF7A8190);

  static bool isDark(Brightness brightness) => brightness == Brightness.dark;

  static Color scaffold(Brightness brightness) {
    return isDark(brightness) ? darkBackgroundPrimary : backgroundPrimary;
  }

  static Color backgroundLayer(Brightness brightness) {
    return isDark(brightness) ? darkBackgroundSecondary : backgroundSecondary;
  }

  static Color surface(Brightness brightness) {
    return isDark(brightness) ? darkSurfacePrimary : surfacePrimary;
  }

  static Color elevatedSurface(Brightness brightness) {
    return isDark(brightness) ? darkSurfaceElevated : surfaceElevated;
  }

  static Color glass(Brightness brightness, {double? alpha}) {
    final base = isDark(brightness) ? darkSurfaceGlass : surfaceGlass;
    return alpha == null ? base : Colors.white.withValues(alpha: alpha);
  }

  static Color border(Brightness brightness) {
    return isDark(brightness) ? darkBorderSubtle : borderSubtle;
  }

  static Color glassBorder(Brightness brightness) {
    return isDark(brightness) ? darkBorderGlass : borderGlass;
  }

  static Color primaryText(Brightness brightness) {
    return isDark(brightness) ? darkTextPrimary : textPrimary;
  }

  static Color secondaryText(Brightness brightness) {
    return isDark(brightness) ? darkTextSecondary : textSecondary;
  }

  static Color mutedText(Brightness brightness) {
    return isDark(brightness) ? darkTextMuted : textMuted;
  }

  // Backward-compatible aliases during migration.
  static const primary = accentPrimary;
  static const primarySoft = Color(0xFF5AA9FF);
  static const accent = accentPrimary;
  static const accentSoft = Color(0xFF6CC5FF);
  static const secondary = accentSecondary;
  static const secondarySoft = accentLime;
  static const success = positive;
  static const successSoft = accentSecondary;
  static const danger = destructive;
  static const dangerSoft = destructive;
  static const warningSoft = warning;
  static const info = accentPrimary;
  static const infoSoft = accentPrimary;
  static const lightBackground = backgroundPrimary;
  static const lightSurface = surfacePrimary;
  static const lightSurfaceSoft = surfaceElevated;
  static const lightSurfaceMuted = backgroundSecondary;
  static const lightStroke = borderSubtle;
  static const lightDivider = borderSubtle;
  static const lightOverlay = Color(0xD9FFFFFF);
  static const lightScrim = Color(0x8A111827);
  static const darkBackground = darkBackgroundPrimary;
  static const darkSurface = darkSurfacePrimary;
  static const darkSurfaceSoft = darkSurfaceElevated;
  static const darkSurfaceMuted = darkBackgroundSecondary;
  static const darkStroke = darkBorderSubtle;
  static const darkDivider = darkBorderSubtle;
  static const darkOverlay = Color(0xCC1C1C1E);
  static const darkScrim = Color(0xB3000000);
  static const textPrimaryLight = textPrimary;
  static const textSecondaryLight = textSecondary;
  static const textTertiaryLight = textMuted;
  static const textPrimaryDark = darkTextPrimary;
  static const textSecondaryDark = darkTextSecondary;
  static const textTertiaryDark = darkTextMuted;
  static const cream = backgroundPrimary;
  static const gold = accentWarm;
  static const goldSoft = accentCoral;
  static const batikBrown = textPrimary;
  static const batikBrownDark = darkBackgroundSecondary;
  static const skyBlue = accentPrimary;
  static const leafGreen = accentSecondary;
  static const cardWhite = surfacePrimary;

  static Color backgroundFor(Brightness brightness) => scaffold(brightness);
  static Color surfaceFor(Brightness brightness) => surface(brightness);
  static Color surfaceSoftFor(Brightness brightness) => elevatedSurface(brightness);
  static Color strokeFor(Brightness brightness) => border(brightness);
  static Color dividerFor(Brightness brightness) => border(brightness);
  static Color primaryTextFor(Brightness brightness) => primaryText(brightness);
  static Color secondaryTextFor(Brightness brightness) => secondaryText(brightness);
  static Color tertiaryTextFor(Brightness brightness) => mutedText(brightness);
}
