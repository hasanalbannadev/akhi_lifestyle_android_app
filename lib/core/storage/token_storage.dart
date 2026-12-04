import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Login token, kept in the Android keystore-backed secure storage.
class TokenStorage {
  TokenStorage([FlutterSecureStorage? storage])
      : _s = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  static const _key = 'akhi_access_token';
  final FlutterSecureStorage _s;
  String? _cache;
  bool _loaded = false;

  Future<String?> read() async {
    if (!_loaded) {
      _cache = await _s.read(key: _key);
      _loaded = true;
    }
    return _cache;
  }

  Future<void> write(String token) async {
    _cache = token;
    _loaded = true;
    await _s.write(key: _key, value: token);
  }

  Future<void> clear() async {
    _cache = null;
    _loaded = true;
    await _s.delete(key: _key);
  }
}
