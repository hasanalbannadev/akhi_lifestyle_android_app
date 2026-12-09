import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/wishlist/presentation/providers/wishlist_provider.dart';

/// Round heart button. Sends guests to login.
class WishlistHeart extends ConsumerWidget {
  const WishlistHeart({super.key, required this.product, this.size = 32});

  final Product product;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(wishlistIdsProvider).contains(product.id);
    return GestureDetector(
      onTap: () async {
        if (!ref.read(isLoggedInProvider)) {
          showSnack(context, 'Please login first to save to your wishlist');
          context.push(Routes.loginFrom(GoRouterState.of(context).uri.toString()));
          return;
        }
        try {
          final now = await ref.read(wishlistProvider.notifier).toggle(product);
          if (context.mounted) {
            showSnack(context, now ? 'Added to wishlist' : 'Removed from wishlist');
          }
        } catch (e) {
          if (context.mounted) showError(context, e);
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Color(0x22000000), blurRadius: 4)],
        ),
        child: Icon(
          saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: size * .55,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
