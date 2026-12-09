import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/core/utils/paged.dart';
import 'package:akhi_lifestyle/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/catalog_extras.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/category.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product_query.dart';
import 'package:akhi_lifestyle/features/catalog/domain/repositories/catalog_repository.dart';

final catalogRepositoryProvider = Provider<CatalogRepository>(
  (ref) => CatalogRepositoryImpl(ref.watch(apiClientProvider)),
);

final categoriesProvider = FutureProvider<List<Category>>(
  (ref) => ref.watch(catalogRepositoryProvider).categories(),
);

final newArrivalsProvider = FutureProvider<List<Product>>(
  (ref) => ref.watch(catalogRepositoryProvider).newArrivals(),
);

final bestSellersProvider = FutureProvider<List<Product>>(
  (ref) => ref.watch(catalogRepositoryProvider).bestSellers(),
);

final productsProvider =
    FutureProvider.autoDispose.family<Paged<Product>, ProductQuery>(
  (ref, q) => ref.watch(catalogRepositoryProvider).products(q),
);

final productProvider = FutureProvider.autoDispose.family<Product, String>(
  (ref, slug) => ref.watch(catalogRepositoryProvider).product(slug),
);

final relatedProvider =
    FutureProvider.autoDispose.family<List<Product>, String>(
  (ref, slug) => ref.watch(catalogRepositoryProvider).related(slug),
);

final suggestProvider =
    FutureProvider.autoDispose.family<List<Suggestion>, String>(
  (ref, q) => ref.watch(catalogRepositoryProvider).suggest(q),
);

final productReviewsProvider =
    FutureProvider.autoDispose.family<ReviewsPage, String>(
  (ref, slug) => ref.watch(catalogRepositoryProvider).reviews(slug),
);

final deliveryZonesProvider = FutureProvider<List<DeliveryZone>>(
  (ref) => ref.watch(catalogRepositoryProvider).zones(),
);

/// Number of products in a category (shown as "(1245)" on category tiles).
final categoryCountProvider = FutureProvider.family<int, String>((ref, slug) async {
  final r = await ref
      .watch(catalogRepositoryProvider)
      .products(ProductQuery(category: slug, pageSize: 1));
  return r.total;
});
