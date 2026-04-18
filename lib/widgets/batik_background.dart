import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BatikBackground extends StatelessWidget {
  const BatikBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: SvgPicture.asset(
            'assets/batik/kawung.svg',
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.brown.withOpacity(0.08), BlendMode.srcIn),
          ),
        ),
        child,
      ],
    );
  }
}
