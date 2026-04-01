import 'package:flutter/material.dart';

import 'app_background_painter.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: AppBackgroundPainter())),
        child,
      ],
    );
  }
}
