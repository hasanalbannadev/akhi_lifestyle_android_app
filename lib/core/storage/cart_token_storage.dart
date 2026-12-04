import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Guest cart id sent as X-Cart-Token (same idea as the website).
class CartTokenStorage {
  CartTokenStorage(this._prefs);

  static const _key = 'akhi_cart_token';
  final SharedPreferences _prefs;

  Future<String> get() async {
    var t = _prefs.getString(_key);
    if (t == null || t.length < 16) {
      t = const Uuid().v4();
      await _prefs.setString(_key, t);
    }
    return t;
  }
}
