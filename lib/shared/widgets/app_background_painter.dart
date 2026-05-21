import 'package:flutter/material.dart';

class AppBackgroundPainter extends CustomPainter {
  const AppBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;

    canvas.drawRect(bounds, Paint()..color = const Color(0xFF080412));

    _drawGlow(
      canvas,
      size,
      color: const Color(0xFF6B21A8).withValues(alpha: 0.65),
      center: Offset(-0.1 * size.width, -0.05 * size.height),
      radius: 0.66 * size.width,
    );
    _drawGlow(
      canvas,
      size,
      color: const Color(0xFF9D174D).withValues(alpha: 0.55),
      center: Offset(1.1 * size.width, 0.15 * size.height),
      radius: 0.60 * size.width,
    );
    _drawGlow(
      canvas,
      size,
      color: const Color(0xFF4C1D95).withValues(alpha: 0.60),
      center: Offset(-0.05 * size.width, 1.05 * size.height),
      radius: 0.54 * size.width,
    );
    _drawGlow(
      canvas,
      size,
      color: const Color(0xFF831843).withValues(alpha: 0.50),
      center: Offset(1.05 * size.width, 0.95 * size.height),
      radius: 0.48 * size.width,
    );

    canvas.drawRect(
      bounds,
      Paint()
        ..blendMode = BlendMode.multiply
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 0.60,
          colors: const [Colors.transparent, Color(0xFF080412)],
          stops: const [0.0, 1.0],
        ).createShader(bounds),
    );
  }

  void _drawGlow(
    Canvas canvas,
    Size size, {
    required Color color,
    required Offset center,
    required double radius,
  }) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = RadialGradient(
        center: Alignment(
          ((center.dx / size.width) * 2) - 1,
          ((center.dy / size.height) * 2) - 1,
        ),
        radius: radius / size.shortestSide,
        colors: [color, color.withValues(alpha: 0.0)],
        stops: const [0.0, 1.0],
      ).createShader(rect);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
