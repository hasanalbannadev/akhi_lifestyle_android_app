import 'package:flutter/material.dart';

/// The real Akhi Lifestyle logo (assets/images/logo_circle.png) with a soft
/// entrance. Its size matches the native Android splash so the hand-over from
/// the system splash to Flutter is seamless.
class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key, this.size = 200});

  final double size;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: .88, end: 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutBack,
        builder: (_, v, child) => Opacity(
          opacity: v.clamp(0.0, 1.0),
          child: Transform.scale(scale: v, child: child),
        ),
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 10)),
            ],
          ),
          child: ClipOval(
            child: Image.asset('assets/images/logo_circle.png', fit: BoxFit.cover),
          ),
        ),
      );
}
