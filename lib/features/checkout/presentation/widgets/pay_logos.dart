import 'package:flutter/material.dart';

/// Tiny brand marks shown at the right of each payment method.
class PayLogo extends StatelessWidget {
  const PayLogo(this.method, {super.key});

  final String method; // cod | sslcommerz | bkash | nagad | rocket ...

  @override
  Widget build(BuildContext context) {
    final k = method.toLowerCase();
    if (k.contains('ssl')) return const _SslLogos();
    if (k.contains('bkash')) {
      return const Icon(Icons.send_rounded, color: Color(0xFFE2136E), size: 26);
    }
    if (k.contains('nagad')) {
      return _Dot(const Color(0xFFF6921E), 'N');
    }
    if (k.contains('rocket')) {
      return _Dot(const Color(0xFF8C3494), 'R');
    }
    return const SizedBox.shrink();
  }
}

class _Dot extends StatelessWidget {
  const _Dot(this.color, this.letter);

  final Color color;
  final String letter;

  @override
  Widget build(BuildContext context) => Container(
        width: 24,
        height: 24,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Text(letter,
            style: const TextStyle(
                color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
      );
}

class _SslLogos extends StatelessWidget {
  const _SslLogos();

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
              color: const Color(0xFF1A4FA0), borderRadius: BorderRadius.circular(3)),
          child: const Text('VISA',
              style: TextStyle(
                  color: Colors.white, fontSize: 8, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(width: 4),
        SizedBox(
          width: 24,
          height: 14,
          child: Stack(children: [
            Positioned(left: 0, child: _c(const Color(0xFFEB001B))),
            Positioned(left: 9, child: _c(const Color(0xFFF79E1B))),
          ]),
        ),
      ]);

  Widget _c(Color c) => Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(color: c.withOpacity(.9), shape: BoxShape.circle));
}
