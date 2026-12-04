import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/network/api_exception.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product_query.dart';
import 'package:akhi_lifestyle/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';

/// Identity of a shop listing (value-equal so it can key the family).
class ShopArgs {
  const ShopArgs({this.category, this.query, this.title});

  final String? category;
  final String? query;
  final String? title;

  @override
  bool operator ==(Object other) =>
      other is ShopArgs &&
      other.category == category &&
      other.query == query &&
      other.title == title;

  @override
  int get hashCode => Object.hash(category, query, title);
}

class ShopState {
  const ShopState({
    this.items = const [],
    this.total = 0,
    this.page = 0,
    this.loading = false,
    this.loadingMore = false,
    this.hasMore = false,
    this.error,
    this.minPrice,
    this.maxPrice,
    this.sort = 'new',
  });

  final List<Product> items;
  final int total;
  final int page;
  final bool loading;
  final bool loadingMore;
  final bool hasMore;
  final String? error;
  final int? minPrice;
  final int? maxPrice;
  final String sort;

  bool get hasPriceFilter => minPrice != null || maxPrice != null;

  ShopState copyWith({
    List<Product>? items,
    int? total,
    int? page,
    bool? loading,
    bool? loadingMore,
    bool? hasMore,
    String? error,
    bool clearError = false,
    int? minPrice,
    int? maxPrice,
    bool setPrice = false,
    String? sort,
  }) =>
      ShopState(
        items: items ?? this.items,
        total: total ?? this.total,
        page: page ?? this.page,
        loading: loading ?? this.loading,
        loadingMore: loadingMore ?? this.loadingMore,
        hasMore: hasMore ?? this.hasMore,
        error: clearError ? null : (error ?? this.error),
        minPrice: setPrice ? minPrice : this.minPrice,
        maxPrice: setPrice ? maxPrice : this.maxPrice,
        sort: sort ?? this.sort,
      );
}

final shopProvider = NotifierProvider.autoDispose
    .family<ShopNotifier, ShopState, ShopArgs>(ShopNotifier.new);

class ShopNotifier extends AutoDisposeFamilyNotifier<ShopState, ShopArgs> {
  CatalogRepository get _repo => ref.read(catalogRepositoryProvider);

  bool get _special =>
      arg.category == null && arg.query == null &&
      (arg.title == 'Best Sellers' || arg.title == 'New Arrivals');

  @override
  ShopState build(ShopArgs arg) {
    Future.microtask(reload);
    return const ShopState(loading: true);
  }

  ProductQuery _query(int page) => ProductQuery(
        q: arg.query,
        category: arg.category,
        minPrice: state.minPrice,
        maxPrice: state.maxPrice,
        sort: state.sort,
        page: page,
      );

  Future<void> reload() async {
    state = state.copyWith(loading: true, clearError: true, items: const [], page: 0);
    try {
      if (_special) {
        final list = arg.title == 'Best Sellers'
            ? await _repo.bestSellers(limit: 50)
            : await _repo.newArrivals(limit: 50);
        state = state.copyWith(loading: false, items: list, total: list.length, page: 1);
        return;
      }
      final r = await _repo.products(_query(1));
      state = state.copyWith(
          loading: false, items: r.items, total: r.total, page: 1, hasMore: r.hasMore);
    } catch (e) {
      state = state.copyWith(loading: false, error: errorText(e));
    }
  }

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    state = state.copyWith(loadingMore: true);
    try {
      final r = await _repo.products(_query(state.page + 1));
      state = state.copyWith(
        loadingMore: false,
        items: [...state.items, ...r.items],
        page: r.page,
        hasMore: r.hasMore,
      );
    } catch (_) {
      state = state.copyWith(loadingMore: false, hasMore: false);
    }
  }

  Future<void> setPrice(int? min, int? max) {
    state = state.copyWith(setPrice: true, minPrice: min, maxPrice: max);
    return reload();
  }

  Future<void> setSort(String sort) {
    state = state.copyWith(sort: sort);
    return reload();
  }
}
