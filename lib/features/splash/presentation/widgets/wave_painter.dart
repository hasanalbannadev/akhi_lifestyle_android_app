import 'package:flutter/material.dart';

/// Soft white waves at the bottom of the splash screen.
class WavePainter extends CustomPainter {
  const WavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    void wave(double top, double amp, double opacity) {
      final p = Path()..moveTo(0, size.height * top);
      p.cubicTo(size.width * .25, size.height * (top - amp), size.width * .55,
          size.height * (top + amp), size.width, size.height * (top - amp / 2));
      p.lineTo(size.width, size.height);
      p.lineTo(0, size.height);
      p.close();
      canvas.drawPath(p, Paint()..color = Colors.white.withOpacity(opacity));
    }

    wave(.62, .06, .10);
    wave(.74, .05, .12);
    wave(.86, .04, .16);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
