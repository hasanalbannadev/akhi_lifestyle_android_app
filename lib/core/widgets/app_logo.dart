import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/hanger_icon.dart';

/// Hanger mark + stacked "Akhi / Lifestyle" wordmark (+ optional tagline).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 72, this.light = false, this.showText = true});

  final double size;
  final bool light;
  final bool showText;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : AppColors.primary;
    final font = size * .62;
    TextStyle word() => GoogleFonts.poppins(
        fontSize: font, fontWeight: FontWeight.w600, height: .98, color: color,
        letterSpacing: -.5);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        HangerIcon(size: size * .72, color: color),
        if (showText) ...[
          SizedBox(height: size * .06),
          Text('Akhi', style: word()),
          Text('Lifestyle', style: word()),
          if (light) ...[
            SizedBox(height: size * .12),
            Text(AppConfig.tagline,
                style: GoogleFonts.poppins(
                    fontSize: size * .14, fontWeight: FontWeight.w500,
                    color: Colors.white)),
          ],
        ],
      ],
    );
  }
}
