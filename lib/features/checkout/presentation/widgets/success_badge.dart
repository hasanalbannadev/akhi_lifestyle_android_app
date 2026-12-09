import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Big pink check circle surrounded by confetti (Order Success screen).
class SuccessBadge extends StatelessWidget {
  const SuccessBadge({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 240,
        height: 190,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Positioned.fill(child: CustomPaint(painter: _ConfettiPainter())),
            Container(
              width: 92,
              height: 92,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Color(0x55E62A78), blurRadius: 16, offset: Offset(0, 6)),
                ],
              ),
              child: const Icon(Icons.check_rounded, color: Colors.white, size: 58),
            ),
          ],
        ),
      );
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter();

  // dx, dy (0..1), size, colour index, shape (0 dot / 1 diamond / 2 bar)
  static const _bits = <List<double>>[
    [.08, .52, 5, 0, 0], [.18, .22, 5, 1, 1], [.30, .06, 4, 2, 0],
    [.46, .03, 4, 0, 1], [.64, .10, 5, 1, 0], [.78, .24, 6, 0, 0],
    [.92, .50, 5, 0, 0], [.84, .80, 4, 2, 2], [.14, .78, 4, 1, 2],
    [.24, .94, 4, 0, 0], [.72, .94, 5, 2, 1], [.52, .98, 4, 1, 0],
    [.36, .36, 3, 2, 0], [.60, .34, 3, 1, 1],
  ];

  static const _colors = [
    Color(0xFFF63E8D), Color(0xFFFFA726), Color(0xFFFA8FC0),
  ];

  @override
  void paint(Canvas canvas, Size s) {
    for (final b in _bits) {
      final p = Paint()..color = _colors[b[3].toInt()];
      final c = Offset(s.width * b[0], s.height * b[1]);
      final r = b[2];
      switch (b[4].toInt()) {
        case 0:
          canvas.drawCircle(c, r, p);
        case 1:
          canvas.save();
          canvas.translate(c.dx, c.dy);
          canvas.rotate(math.pi / 4);
          canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: r * 1.6, height: r * 1.6), p);
          canvas.restore();
        default:
          canvas.save();
          canvas.translate(c.dx, c.dy);
          canvas.rotate(math.pi / 5);
          canvas.drawRRect(
              RRect.fromRectAndRadius(
                  Rect.fromCenter(center: Offset.zero, width: r * 2.6, height: r * .9),
                  const Radius.circular(2)),
              p);
          canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
