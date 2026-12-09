/// App-wide configuration. Override at build time, e.g.
/// flutter run --dart-define=API_URL=https://api.akhilifestyle.com/api/v1
class AppConfig {
  static const apiBase = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://api.akhilifestyle.com/api/v1',
  );

  /// Server root (where /uploads lives) = apiBase without /api/v1.
  static String get origin => apiBase.replaceFirst(RegExp(r'/api/v1/?$'), '');

  /// Website root (policy pages etc.).
  static const siteUrl = String.fromEnvironment(
    'SITE_URL',
    defaultValue: 'https://akhilifestyle.com',
  );

  static const shopName = 'Akhi Lifestyle';
  static const tagline = 'Fashion  •  Beauty  •  More';
  static const slogan = 'Shop Smart… Live Stylish…';

  // Support contacts (set with --dart-define, or leave empty to hide the action).
  static const supportPhone = String.fromEnvironment('SHOP_PHONE');
  static const whatsappNumber = String.fromEnvironment('SHOP_WHATSAPP');
  static const messengerUrl = String.fromEnvironment('SHOP_MESSENGER');
}
