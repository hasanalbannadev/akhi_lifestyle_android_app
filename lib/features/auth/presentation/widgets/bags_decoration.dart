import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Pink shopping-bag illustration at the bottom of the login screen.
class BagsDecoration extends StatelessWidget {
  const BagsDecoration({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 150,
        width: double.infinity,
        child: CustomPaint(painter: _BagsPainter()),
      );
}

class _Bag {
  const _Bag(this.x, this.w, this.h, this.color);

  final double x; // centre, 0..1 of width
  final double w; // fraction of width
  final double h; // fraction of height
  final Color color;
}

class _BagsPainter extends CustomPainter {
  static const _bags = [
    _Bag(.10, .20, .52, Color(0xFFFCCDE7)),
    _Bag(.30, .22, .78, Color(0xFFD81B74)),
    _Bag(.52, .22, .62, Color(0xFFFA8FC0)),
    _Bag(.72, .24, .70, Color(0xFFFCCDE7)),
    _Bag(.90, .22, .56, Color(0xFFF63E8D)),
  ];

  @override
  void paint(Canvas canvas, Size s) {
    // Soft background hill.
    final hill = Path()
      ..moveTo(0, s.height * .45)
      ..quadraticBezierTo(s.width * .3, s.height * .2, s.width * .55, s.height * .4)
      ..quadraticBezierTo(s.width * .8, s.height * .6, s.width, s.height * .3)
      ..lineTo(s.width, s.height)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawPath(hill, Paint()..color = AppColors.pinkBg);

    for (final b in _bags) {
      final w = s.width * b.w, h = s.height * b.h;
      final left = s.width * b.x - w / 2, top = s.height - h;
      final body = RRect.fromRectAndRadius(
          Rect.fromLTWH(left, top, w, h), const Radius.circular(4));
      canvas.drawRRect(body, Paint()..color = b.color);
      // Side fold shade.
      canvas.drawRect(Rect.fromLTWH(left + w * .72, top, w * .28, h),
          Paint()..color = Colors.black.withOpacity(.06));
      // Handle.
      final hp = Path()
        ..moveTo(left + w * .3, top + 2)
        ..quadraticBezierTo(left + w * .5, top - h * .34, left + w * .7, top + 2);
      canvas.drawPath(
          hp,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.2
            ..strokeCap = StrokeCap.round
            ..color = AppColors.primaryDark.withOpacity(.55));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
