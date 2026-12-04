import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order_extras.dart';
import 'package:akhi_lifestyle/features/orders/domain/repositories/orders_repository.dart';

final ordersRepositoryProvider = Provider<OrdersRepository>(
  (ref) => OrdersRepositoryImpl(ref.watch(apiClientProvider)),
);

/// All my orders (empty list for guests).
final ordersProvider = FutureProvider.autoDispose<List<Order>>((ref) async {
  if (!ref.watch(isLoggedInProvider)) return const [];
  return ref.watch(ordersRepositoryProvider).list();
});

final orderProvider = FutureProvider.autoDispose.family<Order, String>(
  (ref, orderNo) => ref.watch(ordersRepositoryProvider).detail(orderNo),
);

final invoiceProvider = FutureProvider.autoDispose.family<Invoice, String>(
  (ref, orderNo) => ref.watch(ordersRepositoryProvider).invoice(orderNo),
);

extension OrderRefresh on WidgetRef {
  /// Reload the list and one order after something changed.
  void refreshOrder(String orderNo) {
    invalidate(ordersProvider);
    invalidate(orderProvider(orderNo));
  }
}
