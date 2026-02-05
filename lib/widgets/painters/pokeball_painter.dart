import 'package:flutter/material.dart';
import 'package:pokemon_test/theme/app_theme.dart';

final class PokeballPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final strokeWidth = size.width * 0.06;
    final buttonRadius = size.width * 0.15;
    final innerButtonRadius = size.width * 0.08;

    // Red top half
    final redPaint = Paint()
      ..color = AppTheme.pokedexRed
      ..style = PaintingStyle.fill;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14159, // pi - starts from top
      3.14159, // pi - half circle
      true,
      redPaint,
    );

    // White bottom half
    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      0,
      3.14159,
      true,
      whitePaint,
    );

    // Black horizontal line in the center
    final linePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      linePaint,
    );

    // Circle outline
    final outlinePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius - strokeWidth / 2, outlinePaint);

    // Center button - outer black circle
    final buttonOuterPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, buttonRadius, buttonOuterPaint);

    // Center button - inner white circle
    final buttonInnerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, innerButtonRadius, buttonInnerPaint);
  }

  @override
  bool shouldRepaint(covariant PokeballPainter oldDelegate) => false;
}
