import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Decorative pink shopping bags at the bottom of the login screen.
class BagsDecoration extends StatelessWidget {
  const BagsDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    Widget bag(double size, double op) => Icon(Icons.shopping_bag_rounded,
        size: size, color: AppColors.primary.withOpacity(op));
    return Container(
      height: 150,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, AppColors.pinkBg],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [bag(70, .35), bag(100, .6), bag(84, .45), bag(60, .3)],
      ),
    );
  }
}
