import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 72, this.light = false, this.showText = true});

  final double size;
  final bool light;
  final bool showText;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : AppColors.primary;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(size / 4),
          child: Image.asset('assets/images/logo.png',
              width: size,
              height: size,
              errorBuilder: (_, __, ___) =>
                  Icon(Icons.checkroom_rounded, size: size, color: color)),
        ),
        if (showText) ...[
          const SizedBox(height: 8),
          Text(AppConfig.shopName,
              style: GoogleFonts.pacifico(fontSize: size / 2.6, color: color)),
          Text(AppConfig.tagline,
              style: TextStyle(
                  fontSize: 11,
                  letterSpacing: .5,
                  color: light ? Colors.white70 : AppColors.muted)),
        ],
      ],
    );
  }
}
