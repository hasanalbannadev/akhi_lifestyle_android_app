import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/cart/presentation/widgets/cart_line_tile.dart';
import 'package:akhi_lifestyle/features/cart/presentation/widgets/coupon_box.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  Future<void> _run(BuildContext context, Future<void> Function() job) async {
    try {
      await job();
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(cartProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: AsyncView<CartView>(
        value: ref.watch(cartProvider),
        onRetry: () => ref.invalidate(cartProvider),
        builder: (cart) {
          if (cart.items.isEmpty) {
            return EmptyState(
              icon: Icons.shopping_bag_outlined,
              title: 'Your cart is empty',
              subtitle: 'Add something you love.',
              actionLabel: 'Continue Shopping',
              onAction: () => context.go(Routes.home),
            );
          }
          final blocked = cart.items.any((l) => !l.inStock);
          return Column(children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: notifier.refresh,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final l in cart.items)
                      CartLineTile(
                        line: l,
                        onQty: (q) => _run(context,
                            () => notifier.setQty(l.productId, q, colorId: l.colorId)),
                        onRemove: () => _run(context,
                            () => notifier.remove(l.productId, colorId: l.colorId)),
                      ),
                    CouponBox(subtotal: cart.subtotal, compact: true),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.line)),
              ),
              child: SafeArea(
                top: false,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('Subtotal', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                    Text(taka(cart.subtotal),
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  ]),
                  const SizedBox(height: 10),
                  AppButton(
                    label: blocked ? 'Remove out-of-stock items' : 'Checkout →',
                    onPressed: blocked ? null : () => context.push(Routes.checkout),
                  ),
                ]),
              ),
            ),
          ]);
        },
      ),
    );
  }
}
