import 'package:flutter/material.dart';

final class PokedexHeaderPainter extends CustomPainter {
  PokedexHeaderPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..lineTo(0, size.height)
      ..lineTo(size.width * 0.5, size.height)
      ..lineTo(size.width * 0.6, size.height + 20)
      ..lineTo(size.width, size.height + 20)
      ..lineTo(size.width, 0)
      ..close();

    canvas
      ..drawShadow(path, Colors.black.withValues(alpha: 0.2), 4, false)
      ..drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
