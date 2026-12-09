import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Clothes-hanger mark used in the Akhi Lifestyle logo (drawn, no image).
class HangerIcon extends StatelessWidget {
  const HangerIcon({super.key, this.size = 48, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size(size, size * .74),
        painter: _HangerPainter(color),
      );
}

class _HangerPainter extends CustomPainter {
  _HangerPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final stroke = w * .075;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Hook: small circle arc, open at the bottom-left, joining the neck.
    final r = w * .1;
    final hookC = Offset(w / 2, r + stroke / 2);
    canvas.drawArc(Rect.fromCircle(center: hookC, radius: r),
        math.pi * .55, math.pi * 1.6, false, paint);

    // Neck + shoulders + base bar.
    final neckTop = Offset(w / 2, hookC.dy + r);
    final neckBottom = Offset(w / 2, h * .38);
    final left = Offset(stroke / 2, h - stroke / 2);
    final right = Offset(w - stroke / 2, h - stroke / 2);
    final path = Path()
      ..moveTo(neckTop.dx, neckTop.dy)
      ..lineTo(neckBottom.dx, neckBottom.dy)
      ..lineTo(left.dx, left.dy)
      ..lineTo(right.dx, right.dy)
      ..lineTo(neckBottom.dx, neckBottom.dy);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_HangerPainter old) => old.color != color;
}
