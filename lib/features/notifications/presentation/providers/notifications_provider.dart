import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/notifications/data/notif_source.dart';
import 'package:akhi_lifestyle/features/notifications/domain/entities/notif_item.dart';

DateTime _when(String iso) =>
    DateTime.tryParse(iso) ?? DateTime.fromMillisecondsSinceEpoch(0);

/// In-app list, built from the customer's orders and returns (newest first).
final notificationItemsProvider =
    FutureProvider.autoDispose<List<NotifItem>>((ref) async {
  if (!ref.watch(isLoggedInProvider)) return const [];
  final api = ref.watch(apiClientProvider);
  final results = await Future.wait([
    NotifSource.orders(api),
    NotifSource.returns(api),
  ]);
  final items = <NotifItem>[
    for (final o in results[0])
      NotifItem(
        id: 'o-${asStr(o['order_no'])}-${asStr(o['status'])}-${asStr(o['payment_status'])}',
        text: orderNotifText(NotifSource.number(o), asStr(o['status'])),
        path: Routes.orderPath(asStr(o['order_no'])),
        createdAt: asStr(o['created_at']),
        isReturn: false,
        status: asStr(o['status']),
      ),
    for (final r in results[1])
      NotifItem(
        id: 'r-${asStr(r['id'])}-${asStr(r['status'])}',
        text: '${returnNotifText(asStr(r['status']))} (#${NotifSource.number(r)})',
        path: Routes.returns,
        createdAt: asStr(r['created_at']),
        isReturn: true,
        status: asStr(r['status']),
      ),
  ];
  items.sort((a, b) => _when(b.createdAt).compareTo(_when(a.createdAt)));
  return items;
});

/// Ids the customer has already seen (persisted in prefs 'notif_read').
final notificationReadProvider =
    NotifierProvider<NotificationReadNotifier, Set<String>>(
        NotificationReadNotifier.new);

class NotificationReadNotifier extends Notifier<Set<String>> {
  static const _key = 'notif_read';
  static const _max = 300;

  @override
  Set<String> build() =>
      (ref.read(sharedPrefsProvider).getStringList(_key) ?? const <String>[])
          .toSet();

  Future<void> markAllRead() async {
    final items = ref.read(notificationItemsProvider).valueOrNull ?? const [];
    final all = <String>{...state, ...items.map((i) => i.id)};
    state = all;
    final keep = all.toList();
    final trimmed = keep.length > _max ? keep.sublist(keep.length - _max) : keep;
    await ref.read(sharedPrefsProvider).setStringList(_key, trimmed);
  }
}
