import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/wishlist/data/repositories/wishlist_repository.dart';

final wishlistRepositoryProvider = Provider<WishlistRepository>(
  (ref) => WishlistRepository(ref.watch(apiClientProvider)),
);

/// Saved products (empty for guests). Methods throw [ApiException] on failure.
final wishlistProvider =
    AsyncNotifierProvider<WishlistNotifier, List<Product>>(WishlistNotifier.new);

final wishlistIdsProvider = Provider<Set<int>>((ref) =>
    (ref.watch(wishlistProvider).valueOrNull ?? const <Product>[])
        .map((p) => p.id)
        .toSet());

class WishlistNotifier extends AsyncNotifier<List<Product>> {
  WishlistRepository get _repo => ref.read(wishlistRepositoryProvider);

  @override
  Future<List<Product>> build() async {
    final user = ref.watch(authProvider).valueOrNull;
    if (user == null) return const [];
    return _repo.list();
  }

  Future<void> refresh() async => state = AsyncData(await _repo.list());

  /// Adds or removes; returns true if the product is now saved.
  Future<bool> toggle(Product p) async {
    final saved = (state.valueOrNull ?? const <Product>[]).any((e) => e.id == p.id);
    if (saved) {
      await _repo.remove(p.id);
    } else {
      await _repo.add(p.id);
    }
    await refresh();
    return !saved;
  }

  Future<void> remove(int id) async {
    await _repo.remove(id);
    await refresh();
  }

  Future<void> moveToCart(int id) async {
    await _repo.moveToCart(id);
    await refresh();
    await ref.read(cartProvider.notifier).refresh();
  }
}
