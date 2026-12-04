import 'package:flutter/material.dart';

/// Colours sampled from the Akhi Lifestyle UI reference.
class AppColors {
  static const primary = Color(0xFFE0287D);
  static const primaryDark = Color(0xFFC21A68);
  static const primarySoft = Color(0xFFFFE0EC);
  static const pinkBg = Color(0xFFFCE4EE);
  static const blush = Color(0xFFFDF4F7);
  static const line = Color(0xFFF0DCE3);
  static const ink = Color(0xFF231F2B);
  static const muted = Color(0xFF6B6475);

  static const success = Color(0xFF2E9E5B);
  static const successSoft = Color(0xFFDDF5E6);
  static const warning = Color(0xFFB26A00);
  static const warningSoft = Color(0xFFFFEBD0);
  static const info = Color(0xFF1E6FD9);
  static const infoSoft = Color(0xFFDDEBFF);
  static const danger = Color(0xFFD93025);
  static const dangerSoft = Color(0xFFFFE0DD);

  static const gradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEE3C8C), Color(0xFFD81B74)],
  );
}
