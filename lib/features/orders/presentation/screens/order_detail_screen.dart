import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/dialogs.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/presentation/providers/orders_provider.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/invoice_sheet.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_body.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/pay_now_card.dart';

class OrderDetailScreen extends ConsumerWidget {
  const OrderDetailScreen({super.key, required this.orderNo});

  final String orderNo;

  Future<void> _run(BuildContext context, WidgetRef ref, Future<void> Function() job) async {
    try {
      await job();
      ref.refreshOrder(orderNo);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(ordersRepositoryProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: AsyncView<Order>(
        value: ref.watch(orderProvider(orderNo)),
        onRetry: () => ref.invalidate(orderProvider(orderNo)),
        builder: (o) => RefreshIndicator(
          onRefresh: () async => ref.refresh(orderProvider(orderNo).future),
          child: ListView(padding: const EdgeInsets.all(16), children: [
            OrderBody(o),
            if (o.needsPayment) PayNowCard(o),
            const SizedBox(height: 16),
            AppButton(label: 'Invoice', outlined: true, onPressed: () => showInvoice(context, orderNo)),
            const SizedBox(height: 10),
            AppButton(
              label: 'Reorder',
              outlined: true,
              onPressed: () => _run(context, ref, () async {
                await repo.reorder(orderNo);
                await ref.read(cartProvider.notifier).refresh();
                if (context.mounted) context.go(Routes.cart);
              }),
            ),
            if (o.isDelivered && !o.hasReturn) ...[
              const SizedBox(height: 10),
              AppButton(
                label: 'Request Return',
                outlined: true,
                onPressed: () => context.push(Routes.returnRequestPath(orderNo)),
              ),
            ],
            if (o.canCancel && !o.cancelRequested) ...[
              const SizedBox(height: 10),
              AppButton(
                label: 'Cancel Order',
                outlined: true,
                onPressed: () async {
                  final ok = await confirmDialog(context, title: 'Cancel this order?');
                  if (!ok || !context.mounted) return;
                  await _run(context, ref, () => repo.cancel(orderNo));
                },
              ),
            ],
          ]),
        ),
      ),
    );
  }
}
