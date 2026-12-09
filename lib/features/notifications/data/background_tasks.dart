import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';
import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/storage/token_storage.dart';
import 'package:akhi_lifestyle/features/notifications/data/notification_checker.dart';
import 'package:akhi_lifestyle/features/notifications/data/notification_service.dart';

const _taskName = 'akhi-notif-check';

/// Entry point of the background isolate (every ~15 min, Android only).
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      DartPluginRegistrant.ensureInitialized();
      final api = ApiClient(tokens: TokenStorage());
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      await NotificationService.instance.init();
      await NotificationChecker(api, prefs).run();
      api.dispose();
    } catch (_) {}
    return true;
  });
}

class BackgroundTasks {
  /// Background polling exists on Android only (never on web/desktop/iOS).
  static bool get _supported => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<void> init() async {
    if (!_supported) return;
    try {
      await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
    } catch (_) {}
  }

  static Future<void> schedule() async {
    if (!_supported) return;
    try {
      await Workmanager().registerPeriodicTask(
        _taskName,
        _taskName,
        frequency: const Duration(minutes: 15),
        constraints: Constraints(networkType: NetworkType.connected),
        existingWorkPolicy: ExistingWorkPolicy.keep,
      );
    } catch (_) {}
  }

  static Future<void> cancel() async {
    if (!_supported) return;
    try {
      await Workmanager().cancelByUniqueName(_taskName);
    } catch (_) {}
  }
}
