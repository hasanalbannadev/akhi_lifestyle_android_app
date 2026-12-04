import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';

/// Last 10 searches, saved on the device.
final recentSearchesProvider =
    NotifierProvider<RecentSearchesNotifier, List<String>>(RecentSearchesNotifier.new);

class RecentSearchesNotifier extends Notifier<List<String>> {
  static const _key = 'recent_searches';

  SharedPreferences get _prefs => ref.read(sharedPrefsProvider);

  @override
  List<String> build() => _prefs.getStringList(_key) ?? <String>[];

  void add(String q) {
    final t = q.trim();
    if (t.isEmpty) return;
    _save([t, ...state.where((e) => e.toLowerCase() != t.toLowerCase())].take(10).toList());
  }

  void remove(String q) => _save(state.where((e) => e != q).toList());

  void clear() => _save(<String>[]);

  void _save(List<String> list) {
    state = list;
    _prefs.setStringList(_key, list);
  }
}
