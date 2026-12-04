import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/guest_login_card.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/notifications/domain/entities/notif_item.dart';
import 'package:akhi_lifestyle/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:akhi_lifestyle/features/notifications/presentation/widgets/notif_tile.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loggedIn = ref.watch(isLoggedInProvider);
    final value = ref.watch(notificationItemsProvider);
    final hasItems = value.valueOrNull?.isNotEmpty ?? false;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (loggedIn && hasItems)
            TextButton(
              onPressed: () =>
                  ref.read(notificationReadProvider.notifier).markAllRead(),
              child: const Text('Mark all read',
                  style: TextStyle(
                      color: AppColors.primary, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
      body: loggedIn
          ? AsyncView<List<NotifItem>>(
              value: value,
              onRetry: () => ref.invalidate(notificationItemsProvider),
              builder: (items) => _List(items: items),
            )
          : Center(
              child: GuestLoginCard(
                message: 'Login to see your order and return updates.',
                onLogin: () => context.push(Routes.loginFrom(Routes.notifications)),
              ),
            ),
    );
  }
}

class _List extends ConsumerWidget {
  const _List({required this.items});

  final List<NotifItem> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (items.isEmpty) {
      return const EmptyState(
        icon: Icons.notifications_none_rounded,
        title: 'No notifications yet',
        subtitle: 'Updates about your orders will show up here.',
      );
    }
    final read = ref.watch(notificationReadProvider);
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () => ref.refresh(notificationItemsProvider.future),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 1, color: AppColors.line),
        itemBuilder: (_, i) => NotifTile(
          item: items[i],
          unread: !read.contains(items[i].id),
          onTap: () => context.push(items[i].path),
        ),
      ),
    );
  }
}
