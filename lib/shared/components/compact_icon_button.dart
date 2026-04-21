import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/utils/pressable_widget.dart';
import 'glass_container.dart';

class CompactIconButton extends StatelessWidget {
  const CompactIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.iconSize = 20,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return PressableWidget(
      onTap: onTap,
      child: GlassContainer(
        width: size,
        height: size,
        blurX: 12,
        blurY: 12,
        padding: EdgeInsets.zero,
        borderRadius: AppRadius.pill,
        fillColor: AppColors.glass(brightness, alpha: brightness == Brightness.dark ? 0.08 : 0.1),
        child: Icon(icon, size: iconSize, color: AppColors.primaryText(brightness)),
      ),
    );
  }
}
