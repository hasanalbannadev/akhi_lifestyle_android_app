import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/storage/cart_token_storage.dart';
import 'package:akhi_lifestyle/core/storage/token_storage.dart';

/// Overridden in main() with the real instance.
final sharedPrefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPrefsProvider not overridden'),
);

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final cartTokenStorageProvider = Provider<CartTokenStorage>(
  (ref) => CartTokenStorage(ref.watch(sharedPrefsProvider)),
);

final apiClientProvider = Provider<ApiClient>((ref) {
  final c = ApiClient(
    tokens: ref.watch(tokenStorageProvider),
    cartTokens: ref.watch(cartTokenStorageProvider),
  );
  ref.onDispose(c.dispose);
  return c;
});
