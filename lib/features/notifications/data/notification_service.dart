import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Thin wrapper over flutter_local_notifications (Android channel 'akhi_orders').
/// Works in the UI isolate (and in a background isolate if one is added later).
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();
  factory NotificationService() => instance;

  static const channelId = 'akhi_orders';
  static const _channelName = 'Order updates';
  static const _channelDesc = 'Order, return and support message alerts';
  static const _icon = '@mipmap/ic_launcher';

  final _plugin = FlutterLocalNotificationsPlugin();
  void Function(String payload)? _onTap;
  bool _ready = false;

  /// [onTap] receives the payload (a route path) when a notification is tapped,
  /// including the one that launched the app from a terminated state.
  Future<void> init({void Function(String payload)? onTap}) async {
    if (onTap != null) _onTap = onTap;
    if (_ready) return;
    try {
      await _plugin.initialize(
        const InitializationSettings(
          android: AndroidInitializationSettings(_icon),
        ),
        onDidReceiveNotificationResponse: _handle,
      );
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(const AndroidNotificationChannel(
            channelId,
            _channelName,
            description: _channelDesc,
            importance: Importance.high,
          ));
      _ready = true;
      final launch = await _plugin.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp ?? false) {
        _handle(launch!.notificationResponse);
      }
    } catch (_) {
      // Notifications are optional; never break the app.
    }
  }

  /// Android 13+ runtime permission.
  Future<void> requestPermission() async {
    try {
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    } catch (_) {}
  }

  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    if (!_ready) await init();
    if (!_ready) return;
    await _plugin.show(
      id,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.high,
          priority: Priority.high,
          icon: _icon,
        ),
      ),
      payload: payload,
    );
  }

  void _handle(NotificationResponse? r) {
    final p = r?.payload;
    if (p == null || p.isEmpty) return;
    _onTap?.call(p);
  }
}
