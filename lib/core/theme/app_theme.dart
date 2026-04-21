import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_text_styles.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return _buildTheme(Brightness.light);
  }

  static ThemeData get darkTheme {
    return _buildTheme(Brightness.dark);
  }

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final textTheme = AppTextStyles.buildTextTheme(
      Typography.blackCupertino.apply(),
      primaryText: AppColors.primaryText(brightness),
      secondaryText: AppColors.secondaryText(brightness),
    );
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.accentPrimary,
      onPrimary: Colors.white,
      secondary: AppColors.accentSecondary,
      onSecondary: Colors.white,
      error: AppColors.destructive,
      onError: Colors.white,
      surface: AppColors.surface(brightness),
      onSurface: AppColors.primaryText(brightness),
      primaryContainer: AppColors.accentPrimary.withValues(alpha: isDark ? 0.28 : 0.14),
      onPrimaryContainer: AppColors.accentPrimary,
      secondaryContainer: AppColors.accentSecondary.withValues(alpha: isDark ? 0.24 : 0.14),
      onSecondaryContainer: AppColors.accentSecondary,
      tertiary: AppColors.accentWarm,
      onTertiary: Colors.white,
      tertiaryContainer: AppColors.accentWarm.withValues(alpha: isDark ? 0.24 : 0.14),
      onTertiaryContainer: AppColors.accentWarm,
      errorContainer: AppColors.destructive.withValues(alpha: isDark ? 0.24 : 0.12),
      onErrorContainer: AppColors.destructive,
      surfaceContainerHighest: AppColors.elevatedSurface(brightness),
      onSurfaceVariant: AppColors.secondaryText(brightness),
      outline: AppColors.border(brightness),
      outlineVariant: AppColors.glassBorder(brightness),
      shadow: Colors.black,
      scrim: Colors.black.withValues(alpha: 0.24),
      inverseSurface: isDark ? AppColors.surfacePrimary : AppColors.darkSurfacePrimary,
      onInverseSurface: isDark ? AppColors.textPrimary : AppColors.darkTextPrimary,
      inversePrimary: AppColors.accentPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTextStyles.platformFontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.scaffold(brightness),
      canvasColor: AppColors.backgroundLayer(brightness),
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      cupertinoOverrideTheme: NoDefaultCupertinoThemeData(
        primaryColor: AppColors.accentPrimary,
        scaffoldBackgroundColor: AppColors.scaffold(brightness),
        barBackgroundColor: AppColors.surface(brightness).withValues(alpha: isDark ? 0.88 : 0.92),
        textTheme: CupertinoTextThemeData(
          textStyle: textTheme.bodyMedium,
          navTitleTextStyle: textTheme.titleMedium,
          navLargeTitleTextStyle: textTheme.displayMedium,
          navActionTextStyle: textTheme.bodyMedium?.copyWith(color: AppColors.accentPrimary),
        ),
      ),
      splashFactory: NoSplash.splashFactory,
      dividerColor: Colors.transparent,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.primaryText(brightness),
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: AppColors.primaryText(brightness)),
        titleTextStyle: textTheme.titleLarge,
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.mutedText(brightness)),
        labelStyle: textTheme.bodyMedium?.copyWith(color: AppColors.secondaryText(brightness)),
        helperStyle: textTheme.bodySmall?.copyWith(color: AppColors.secondaryText(brightness)),
        errorStyle: const TextStyle(color: AppColors.danger),
        filled: true,
        fillColor: AppColors.surface(brightness).withValues(alpha: isDark ? 0.9 : 0.78),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: AppColors.border(brightness), width: 0.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.accentPrimary, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.danger, width: 1.4),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.accentPrimary,
        selectionColor: AppColors.accentPrimary.withValues(alpha: 0.2),
        selectionHandleColor: AppColors.accentPrimary,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface(brightness),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        shadowColor: Colors.transparent,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.transparent,
        indicatorColor: AppColors.accentPrimary.withValues(alpha: 0.12),
        labelTextStyle: WidgetStateProperty.all(textTheme.labelSmall),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accentPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.accentPrimary,
          side: const BorderSide(color: AppColors.accentPrimary, width: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface(brightness),
        selectedColor: AppColors.accentPrimary,
        secondarySelectedColor: AppColors.accentPrimary,
        disabledColor: AppColors.backgroundLayer(brightness),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        labelStyle: textTheme.bodySmall!.copyWith(color: AppColors.secondaryText(brightness)),
        secondaryLabelStyle: textTheme.bodySmall!.copyWith(color: Colors.white),
        brightness: brightness,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
        side: BorderSide(color: AppColors.border(brightness), width: 0.6),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface(brightness),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadius.xl))),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      dividerTheme: const DividerThemeData(
        color: Colors.transparent,
        space: 0,
        thickness: 0,
      ),
      iconTheme: IconThemeData(color: AppColors.primaryText(brightness)),
    );
  }
}
