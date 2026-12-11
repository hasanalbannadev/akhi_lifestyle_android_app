/// Hook for background (app closed) notification checks.
/// Foreground checks run every minute and on resume (see notification_watcher_provider.dart).
class BackgroundTasks {
  static Future<void> init() async {}

  static Future<void> schedule() async {}

  static Future<void> cancel() async {}
}