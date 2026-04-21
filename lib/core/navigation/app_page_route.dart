import 'package:flutter/material.dart';

import '../theme/app_curves.dart';
import '../theme/app_durations.dart';

class AppPageRoute<T> extends PageRouteBuilder<T> {
  AppPageRoute({required Widget page, RouteSettings? settings})
      : super(
          settings: settings,
          pageBuilder: (_, animation, secondaryAnimation) => page,
          transitionDuration: AppDurations.slow,
          reverseTransitionDuration: AppDurations.normal,
          transitionsBuilder: (_, animation, secondaryAnimation, child) {
            final curved = CurvedAnimation(parent: animation, curve: AppCurves.smooth);
            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.04),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(parent: animation, curve: AppCurves.decelerate),
                ),
                child: child,
              ),
            );
          },
        );
}
