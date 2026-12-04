import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/core/widgets/login_prompt.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/wishlist/presentation/providers/wishlist_provider.dart';
import 'package:akhi_lifestyle/features/wishlist/presentation/widgets/wishlist_row.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loggedIn = ref.watch(isLoggedInProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('My Wishlist')),
      body: !loggedIn
          ? const LoginPrompt(from: Routes.wishlist, message: 'Login to see your wishlist')
          : AsyncView(
              value: ref.watch(wishlistProvider),
              onRetry: () => ref.invalidate(wishlistProvider),
              builder: (items) {
                if (items.isEmpty) {
                  return EmptyState(
                    icon: Icons.favorite_border_rounded,
                    title: 'Your wishlist is empty',
                    actionLabel: 'Continue Shopping',
                    onAction: () => context.go(Routes.home),
                  );
                }
                return RefreshIndicator(
                  onRefresh: () => ref.read(wishlistProvider.notifier).refresh(),
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (final p in items)
                        WishlistRow(
                          product: p,
                          onDelete: () => _run(context,
                              () => ref.read(wishlistProvider.notifier).remove(p.id)),
                          onMove: () => _run(context, () async {
                            await ref.read(wishlistProvider.notifier).moveToCart(p.id);
                            if (context.mounted) showSnack(context, 'Moved to cart');
                          }),
                        ),
                      const SizedBox(height: 8),
                      AppButton(
                        label: 'Continue Shopping',
                        outlined: true,
                        onPressed: () => context.go(Routes.home),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Future<void> _run(BuildContext context, Future<void> Function() job) async {
    try {
      await job();
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }
}
