import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';

class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.blurX = 20,
    this.blurY = 20,
    this.blur,
    this.fillColor = const Color(0x1AFFFFFF),
    this.borderRadius = AppRadius.lg,
    this.border,
    this.shadows,
    this.shimmerOverlay,
    this.padding,
    this.width,
    this.height,
    this.useBackdrop = true,
  });

  final Widget child;
  final double blurX;
  final double blurY;
  final double? blur;
  final Color fillColor;
  final double borderRadius;
  final Border? border;
  final List<BoxShadow>? shadows;
  final Gradient? shimmerOverlay;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final bool useBackdrop;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final box = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border ?? Border.all(color: AppColors.glassBorder(brightness), width: 0.5),
        boxShadow: shadows ?? (brightness == Brightness.dark ? const [] : AppShadows.cardSoft),
        gradient: shimmerOverlay,
      ),
      child: child,
    );

    final clipped = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: useBackdrop
          ? BackdropFilter(
              filter: ImageFilter.blur(sigmaX: blur ?? blurX, sigmaY: blur ?? blurY),
              child: box,
            )
          : box,
    );

    return RepaintBoundary(child: clipped);
  }
}

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = AppRadius.lg,
    this.color,
    this.shadow,
    this.useBackdrop = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? color;
  final List<BoxShadow>? shadow;
  final bool useBackdrop;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return GlassContainer(
      padding: padding,
      borderRadius: radius,
      blurX: 16,
      blurY: 16,
      useBackdrop: useBackdrop,
      fillColor: color ?? AppColors.glass(brightness, alpha: brightness == Brightness.dark ? 0.08 : 0.12),
      border: Border.all(color: AppColors.glassBorder(brightness), width: 0.5),
      shadows: shadow ?? (brightness == Brightness.dark ? const [] : AppShadows.cardSoft),
      shimmerOverlay: AppGradients.glassShimmer,
      child: child,
    );
  }
}
