import 'package:flutter/material.dart';

/// Colours sampled from the Akhi Lifestyle UI reference.
class AppColors {
  static const primary = Color(0xFFE62A78);
  static const primaryDark = Color(0xFFC40842);
  static const primarySoft = Color(0xFFFCCDE7);
  static const pinkBg = Color(0xFFFDE9F6);
  static const blush = Color(0xFFFEF7FB);
  static const line = Color(0xFFF3D9E6);
  static const onboardTitle = Color(0xFF8F1747);
  static const ink = Color(0xFF1C1628);
  static const muted = Color(0xFF5E5165);

  static const success = Color(0xFF2D7A33);
  static const successSoft = Color(0xFFD4FCCB);
  static const warning = Color(0xFFE8561B);
  static const warningSoft = Color(0xFFFEECC1);
  static const info = Color(0xFF26478F);
  static const infoSoft = Color(0xFFD3E7F8);
  static const danger = Color(0xFFD93025);
  static const dangerSoft = Color(0xFFFFE0DD);

  /// Palette from the UI-kit screen (swatches 1-6).
  static const kit = [
    Color(0xFFC40842), Color(0xFFF63E8D), Color(0xFFF93D94),
    Color(0xFFFA8FC0), Color(0xFFFCCDE7), Color(0xFFFDE9F6),
  ];

  static const gradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEB2E80), Color(0xFFDD2C7C), Color(0xFFD01F6F)],
  );
}
