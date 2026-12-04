import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/coupon_provider.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order_extras.dart';
import 'package:akhi_lifestyle/features/orders/presentation/providers/orders_provider.dart';
import 'package:akhi_lifestyle/features/payments/presentation/providers/payments_provider.dart';

/// Creates the order, then routes to success / the card payment page.
Future<void> placeOrder(
  WidgetRef ref,
  BuildContext context, {
  required Address address,
  required String method,
  required bool manual,
  String? sender,
  String? trx,
}) async {
  final draft = OrderDraft(
    shipName: address.recipientName,
    district: address.district,
    area: address.area,
    address: address.addressLine,
    paymentMethod: method,
    senderNumber: manual ? sender : null,
    trxId: manual ? trx : null,
    couponCode: ref.read(couponCodeProvider),
  );
  final order = await ref.read(ordersRepositoryProvider).create(draft);
  ref.read(couponCodeProvider.notifier).state = null;
  ref.invalidate(ordersProvider);
  await ref.read(cartProvider.notifier).refresh();
  if (!context.mounted) return;
  if (method != 'sslcommerz') {
    context.go(Routes.orderSuccessPath(order.orderNo));
    return;
  }
  try {
    final url = await ref.read(paymentsRepositoryProvider).sslcommerzInit(order.orderNo);
    if (context.mounted) {
      context.push(Routes.payWeb, extra: {'url': url, 'orderNo': order.orderNo});
    }
  } catch (e) {
    if (!context.mounted) return;
    context.go(Routes.orderPath(order.orderNo));
    showError(context, e);
  }
}
