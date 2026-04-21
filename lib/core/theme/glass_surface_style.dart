import 'dart:ui';

import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_gradients.dart';

class GlassSurfaceStyle {
  const GlassSurfaceStyle({
    required this.sigma,
    required this.start,
    required this.end,
    required this.stroke,
    required this.shadow,
    required this.overlayGradient,
  });

  final double sigma;
  final Color start;
  final Color end;
  final Color stroke;
  final Color shadow;
  final Gradient overlayGradient;

  static GlassSurfaceStyle resolve(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return const GlassSurfaceStyle(
        sigma: 20,
        start: Color(0xCC1D2430),
        end: Color(0x99273342),
        stroke: AppColors.darkStroke,
        shadow: Color(0x77000000),
        overlayGradient: AppGradients.glassShimmer,
      );
    }
    return const GlassSurfaceStyle(
      sigma: 16,
      start: Color(0xE6FFFFFF),
      end: Color(0xB8F4F7FB),
      stroke: AppColors.lightStroke,
      shadow: Color(0x1F16223A),
      overlayGradient: AppGradients.glassShimmer,
    );
  }

  ImageFilter blurFilter() => ImageFilter.blur(sigmaX: sigma, sigmaY: sigma);
}
