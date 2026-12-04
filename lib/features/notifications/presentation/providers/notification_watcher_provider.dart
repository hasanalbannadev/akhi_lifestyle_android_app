import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/notifications/data/background_tasks.dart';
import 'package:akhi_lifestyle/features/notifications/data/notification_checker.dart';
import 'package:akhi_lifestyle/features/notifications/data/notification_service.dart';

class _ResumeObserver with WidgetsBindingObserver {
  _ResumeObserver(this.onResume);
  final VoidCallback onResume;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) onResume();
  }
}

/// Watch once near the app root (e.g. `ref.watch(notificationWatcherProvider)`
/// in the root widget). While logged in it checks for updates immediately,
/// every 60s and on app resume, and keeps the background task scheduled.
final notificationWatcherProvider = Provider<void>((ref) {
  // 0 = still loading, 1 = guest, 2 = logged in
  final state = ref.watch(authProvider
      .select((a) => !a.hasValue ? 0 : (a.valueOrNull == null ? 1 : 2)));
  if (state == 0) return;
  if (state == 1) {
    BackgroundTasks.cancel();
    return;
  }
  final checker = NotificationChecker(
    ref.watch(apiClientProvider),
    ref.watch(sharedPrefsProvider),
  );
  NotificationService.instance.requestPermission();
  BackgroundTasks.schedule();
  checker.run();
  final timer = Timer.periodic(const Duration(seconds: 60), (_) => checker.run());
  final observer = _ResumeObserver(checker.run);
  WidgetsBinding.instance.addObserver(observer);
  ref.onDispose(() {
    timer.cancel();
    WidgetsBinding.instance.removeObserver(observer);
  });
});
