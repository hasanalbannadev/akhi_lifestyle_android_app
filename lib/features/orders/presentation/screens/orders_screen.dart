import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/presentation/providers/orders_provider.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_card.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  static const _tabs = <String, List<String>?>{
    'All': null,
    'Pending': ['pending', 'confirmed', 'processing'],
    'Shipped': ['shipped'],
    'Delivered': ['delivered'],
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(ordersProvider);
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Orders'),
          bottom: TabBar(
            labelColor: AppColors.ink,
            indicatorColor: AppColors.kit[0],
            unselectedLabelColor: AppColors.ink,
            labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
            tabs: [for (final t in _tabs.keys) Tab(text: t)],
          ),
        ),
        body: AsyncView<List<Order>>(
          value: async,
          onRetry: () => ref.invalidate(ordersProvider),
          builder: (orders) => TabBarView(children: [
            for (final f in _tabs.values) _list(context, ref, orders, f),
          ]),
        ),
      ),
    );
  }

  Widget _list(BuildContext context, WidgetRef ref, List<Order> all, List<String>? f) {
    final items = f == null ? all : all.where((o) => f.contains(o.status)).toList();
    if (items.isEmpty) {
      return EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'No orders here',
        actionLabel: 'Start Shopping',
        onAction: () => context.go(Routes.home),
      );
    }
    return RefreshIndicator(
      onRefresh: () async => ref.refresh(ordersProvider.future),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [for (final o in items) OrderCard(o)],
      ),
    );
  }
}
