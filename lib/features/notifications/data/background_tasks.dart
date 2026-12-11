/// Hook for background (app closed) notification checks.
///
/// The app checks for order / return / chat updates every minute while it is
/// running and again whenever it comes back to the foreground (see
/// notification_watcher_provider.dart). Checks while the app is fully closed
/// need a push service (Firebase Cloud Messaging) with backend support, or the
/// `workmanager` plugin; they are left out on purpose so the project builds on
/// every current Flutter / Android Gradle version. These methods are kept so
/// such a background task can be plugged in here later without touching the rest.
class BackgroundTasks {
  static Future<void> init() async {}

  static Future<void> schedule() async {}

  static Future<void> cancel() async {}
}
