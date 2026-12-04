import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Filled pink app bar (used by Categories, as in the design).
class PinkAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PinkAppBar({super.key, required this.title, this.actions, this.bottom});

  final String title;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) => AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: Text(title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 18)),
        centerTitle: true,
        actions: actions,
        bottom: bottom,
      );
}
