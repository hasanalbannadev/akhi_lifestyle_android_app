import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/notifications/data/notif_source.dart';
import 'package:akhi_lifestyle/features/notifications/data/notification_service.dart';

class _Ping {
  const _Ping(this.key, this.title, this.body, this.payload);
  final String key;
  final String title;
  final String body;
  final String payload;
}

/// Polls orders / returns / support and shows a local notification whenever
/// something changed since the last check. Never throws.
class NotificationChecker {
  NotificationChecker(this._api, this._prefs);

  static const snapshotKey = 'notif_snapshot';
  static const enabledKey = 'notif_enabled';

  final ApiClient _api;
  final SharedPreferences _prefs;
  bool _running = false;

  Future<void> run() async {
    if (_running) return;
    _running = true;
    try {
      await _run();
    } catch (_) {
      // swallow: a failed check just tries again next time
    } finally {
      _running = false;
    }
  }

  Future<void> _run() async {
    final token = await _api.tokens.read();
    if (token == null || token.isEmpty) return;
    final old = _load();
    final next = Map<String, String>.from(old);
    final pings = <_Ping>[];
    await _guard(() => _orders(old, next, pings));
    await _guard(() => _returns(old, next, pings));
    await _guard(() => _support(old, next, pings));
    await _prefs.setString(snapshotKey, jsonEncode(next));
    if (!(_prefs.getBool(enabledKey) ?? true)) return;
    for (final p in pings) {
      await _guard(() => NotificationService.instance.show(
          id: notifId(p.key), title: p.title, body: p.body, payload: p.payload));
    }
  }

  Future<void> _guard(Future<void> Function() f) async {
    try {
      await f();
    } catch (_) {}
  }

  Map<String, String> _load() {
    try {
      final raw = _prefs.getString(snapshotKey);
      if (raw == null) return {};
      return asMap(jsonDecode(raw)).map((k, v) => MapEntry(k, asStr(v)));
    } catch (_) {
      return {};
    }
  }

  // A source is "seeded" once its marker (#o / #r / #s) exists; the first
  // successful read only records state and stays silent.
  Future<void> _orders(
      Map<String, String> old, Map<String, String> next, List<_Ping> out) async {
    final rows = await NotifSource.orders(_api);
    next.removeWhere((k, _) => k.startsWith('o:'));
    for (final o in rows) {
      final no = asStr(o['order_no']);
      if (no.isEmpty) continue;
      final st = asStr(o['status']);
      next['o:$no'] = st;
      final prev = old['o:$no'];
      if (old.containsKey('#o') && prev != null && prev != st) {
        out.add(_Ping('o:$no', 'Order update', orderNotifText(NotifSource.number(o), st),
            Routes.orderPath(no)));
      }
    }
    next['#o'] = '1';
  }

  Future<void> _returns(
      Map<String, String> old, Map<String, String> next, List<_Ping> out) async {
    final rows = await NotifSource.returns(_api);
    next.removeWhere((k, _) => k.startsWith('r:'));
    for (final r in rows) {
      final id = asStr(r['id']);
      if (id.isEmpty) continue;
      final st = asStr(r['status']);
      next['r:$id'] = st;
      final prev = old['r:$id'];
      if (old.containsKey('#r') && prev != null && prev != st) {
        out.add(_Ping('r:$id', 'Return update', returnNotifText(st), Routes.returns));
      }
    }
    next['#r'] = '1';
  }

  Future<void> _support(
      Map<String, String> old, Map<String, String> next, List<_Ping> out) async {
    final n = await NotifSource.supportUnread(_api);
    next['s'] = '$n';
    if (old.containsKey('#s') && n > asInt(old['s'])) {
      out.add(const _Ping('support', 'Akhi Lifestyle',
          'New message from Akhi Lifestyle', Routes.supportChat));
    }
    next['#s'] = '1';
  }
}
