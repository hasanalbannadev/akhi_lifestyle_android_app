import 'package:akhi_lifestyle/core/config/app_config.dart';

/// Turns whatever the backend stored into a loadable URL.
/// Images saved with localhost / any other host under /uploads are re-pointed
/// to the real API server (same trick as the website).
String? imageUrl(String? u) {
  if (u == null || u.trim().isEmpty || u.startsWith('data:')) return null;
  final up = RegExp(r'^(?:https?:)?//[^/]+(/uploads/.+)$', caseSensitive: false)
      .firstMatch(u);
  if (up != null) return AppConfig.origin + up.group(1)!;
  if (u.startsWith('//')) return 'https:$u';
  if (RegExp(r'^https?://').hasMatch(u)) return u;
  return AppConfig.origin + (u.startsWith('/') ? u : '/$u');
}
