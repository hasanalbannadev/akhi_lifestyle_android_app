import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';
import 'package:akhi_lifestyle/features/cart/domain/repositories/cart_repository.dart';

final cartRepositoryProvider = Provider<CartRepository>(
  (ref) => CartRepositoryImpl(ref.watch(apiClientProvider)),
);

/// The shopping cart (works for guests through the cart token).
/// Mutating methods throw [ApiException] on failure; callers show a snackbar.
final cartProvider =
    AsyncNotifierProvider<CartNotifier, CartView>(CartNotifier.new);

/// Number shown on the cart badge.
final cartCountProvider =
    Provider<int>((ref) => ref.watch(cartProvider).valueOrNull?.count ?? 0);

class CartNotifier extends AsyncNotifier<CartView> {
  CartRepository get _repo => ref.read(cartRepositoryProvider);

  @override
  Future<CartView> build() => _repo.get();

  Future<void> refresh() async => state = AsyncData(await _repo.get());

  Future<void> add(int productId, {int quantity = 1, int? colorId}) async =>
      state = AsyncData(
          await _repo.add(productId, quantity: quantity, colorId: colorId));

  Future<void> _queue = Future.value();

  /// Updates run one after another so quick taps on different lines cannot
  /// overwrite each other's server response.
  Future<void> setQty(int productId, int quantity, {int colorId = 0}) {
    final run = _queue.catchError((_) {}).then(
        (_) async => state = AsyncData(await _repo.setQty(productId, quantity, colorId: colorId)));
    _queue = run;
    return run;
  }

  Future<void> remove(int productId, {int colorId = 0}) async =>
      state = AsyncData(await _repo.remove(productId, colorId: colorId));

  Future<void> clear() async => state = AsyncData(await _repo.clear());
}
