import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';

/// Hamburger (auto, because the Scaffold has a drawer) + title + cart badge.
class HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartCountProvider);
    return AppBar(
      centerTitle: true,
      title: Text(
        AppConfig.shopName,
        style: GoogleFonts.poppins(
            fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.primary),
      ),
      actions: [
        IconButton(
          onPressed: () => context.go(Routes.cart),
          icon: Badge(
            isLabelVisible: count > 0,
            backgroundColor: AppColors.primary,
            label: Text('$count'),
            child: const Icon(Icons.shopping_cart_outlined,
                color: AppColors.primary),
          ),
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}
