import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/utils/paged.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/shop_provider.dart';

void main() {
  group('ShopArgs', () {
    test('is value-equal so it can key a provider family', () {
      expect(const ShopArgs(category: 'women', title: 'Women'),
          const ShopArgs(category: 'women', title: 'Women'));
      expect(const ShopArgs(category: 'women').hashCode,
          const ShopArgs(category: 'women').hashCode);
    });
    test('differs when any field differs', () {
      expect(const ShopArgs(category: 'women') == const ShopArgs(category: 'men'), isFalse);
      expect(const ShopArgs(query: 'a') == const ShopArgs(query: 'b'), isFalse);
    });
  });

  group('ShopState', () {
    test('defaults', () {
      const s = ShopState();
      expect(s.sort, 'new');
      expect(s.items, isEmpty);
      expect(s.hasPriceFilter, isFalse);
    });
    test('copyWith keeps untouched fields and can clear the error', () {
      final s = const ShopState(total: 10, error: 'boom').copyWith(page: 2);
      expect(s.total, 10);
      expect(s.page, 2);
      expect(s.error, 'boom');
      expect(s.copyWith(clearError: true).error, isNull);
    });
    test('price filter can be set and removed', () {
      final on = const ShopState().copyWith(setPrice: true, minPrice: 100, maxPrice: 500);
      expect(on.hasPriceFilter, isTrue);
      final off = on.copyWith(setPrice: true);
      expect(off.hasPriceFilter, isFalse);
    });
  });

  group('Paged.hasMore', () {
    test('true while more pages remain', () {
      expect(const Paged<int>(items: [], total: 45, page: 1, pageSize: 20).hasMore, isTrue);
    });
    test('false on the last page', () {
      expect(const Paged<int>(items: [], total: 45, page: 3, pageSize: 20).hasMore, isFalse);
      expect(const Paged<int>(items: [], total: 20, page: 1, pageSize: 20).hasMore, isFalse);
    });
  });
}
