import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';
import 'package:akhi_lifestyle/features/cart/domain/repositories/cart_repository.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';

/// In-memory cart that, like the server, changes exactly one line.
class _FakeCart implements CartRepository {
  final lines = <int, int>{1: 1, 2: 1, 3: 1};
  final calls = <String>[];

  CartView _view() => CartView(
        items: [
          for (final e in lines.entries)
            CartLine(productId: e.key, name: 'P${e.key}', slug: 'p${e.key}', unitPrice: 10, quantity: e.value, lineTotal: 10.0 * e.value),
        ],
        count: lines.values.fold(0, (a, b) => a + b),
      );

  @override
  Future<CartView> get() async => _view();

  @override
  Future<CartView> setQty(int productId, int quantity, {int colorId = 0}) async {
    calls.add('$productId:$quantity');
    lines[productId] = quantity;
    return _view();
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  test('changing one cart line leaves the other lines untouched', () async {
    final repo = _FakeCart();
    final c = ProviderContainer(overrides: [cartRepositoryProvider.overrideWithValue(repo)]);
    addTearDown(c.dispose);
    await c.read(cartProvider.future);
    await c.read(cartProvider.notifier).setQty(1, 2);
    final q = {for (final l in c.read(cartProvider).value!.items) l.productId: l.quantity};
    expect(q, {1: 2, 2: 1, 3: 1});
    expect(repo.calls, ['1:2']);
    await c.read(cartProvider.notifier).setQty(1, 1);
    expect({for (final l in c.read(cartProvider).value!.items) l.productId: l.quantity}, {1: 1, 2: 1, 3: 1});
  });
}
