import 'package:flutter/material.dart';

import '../theme/app_curves.dart';
import '../theme/app_durations.dart';

class PressableWidget extends StatefulWidget {
  const PressableWidget({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scaleDown = 0.97,
    this.borderRadius,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scaleDown;
  final double? borderRadius;

  @override
  State<PressableWidget> createState() => _PressableWidgetState();
}

class _PressableWidgetState extends State<PressableWidget> {
  double _scale = 1;

  void _setScale(double value) {
    if (_scale == value) return;
    setState(() => _scale = value);
  }

  @override
  Widget build(BuildContext context) {
    final child = AnimatedScale(
      scale: _scale,
      duration: AppDurations.fast,
      curve: AppCurves.spring,
      child: widget.child,
    );

    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: (_) => _setScale(widget.scaleDown),
      onTapUp: (_) => _setScale(1),
      onTapCancel: () => _setScale(1),
      child: child,
    );
  }
}
