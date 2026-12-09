import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Fake search field: tapping opens the real SearchScreen.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => context.push(Routes.search),
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(color: Color(0x1AE62A78), blurRadius: 10, offset: Offset(0, 3)),
              ],
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: AppColors.ink, size: 20),
                SizedBox(width: 10),
                Text('Search products...',
                    style: TextStyle(color: AppColors.muted)),
              ],
            ),
          ),
        ),
      );
}
