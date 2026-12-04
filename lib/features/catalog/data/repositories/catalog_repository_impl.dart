import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/core/utils/paged.dart';
import 'package:akhi_lifestyle/features/catalog/data/models/catalog_extras_model.dart';
import 'package:akhi_lifestyle/features/catalog/data/models/category_model.dart';
import 'package:akhi_lifestyle/features/catalog/data/models/product_model.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/catalog_extras.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/category.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product_query.dart';
import 'package:akhi_lifestyle/features/catalog/domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<Category>> categories() async =>
      asMapList(await _api.get('/categories')).map(CategoryModel.fromJson).toList();

  @override
  Future<Paged<Product>> products(ProductQuery q) async {
    final j = asMap(await _api.get('/products', query: q.toQuery()));
    return Paged<Product>(
      items: ProductModel.list(j['items']),
      total: asInt(j['total']),
      page: asInt(j['page'], q.page),
      pageSize: asInt(j['page_size'], q.pageSize),
    );
  }

  @override
  Future<Product> product(String slug) async =>
      ProductModel.fromJson(asMap(await _api.get('/products/$slug')));

  @override
  Future<List<Product>> related(String slug, {int limit = 8}) async =>
      ProductModel.list(await _api.get('/products/$slug/related', query: {'limit': limit}));

  @override
  Future<List<Product>> newArrivals({int limit = 12}) async =>
      ProductModel.list(await _api.get('/products/new', query: {'limit': limit}));

  @override
  Future<List<Product>> bestSellers({int limit = 12}) async =>
      ProductModel.list(await _api.get('/products/best-sellers', query: {'limit': limit}));

  @override
  Future<List<Suggestion>> suggest(String q) async =>
      asMapList(await _api.get('/search/suggest', query: {'q': q}))
          .map(suggestionFromJson)
          .toList();

  @override
  Future<ReviewsPage> reviews(String slug, {int page = 1}) async =>
      reviewsPageFromJson(asMap(await _api.get('/products/$slug/reviews',
          query: {'page': page, 'page_size': 10})));

  @override
  Future<List<DeliveryZone>> zones() async =>
      asMapList(await _api.get('/delivery/zones')).map(deliveryZoneFromJson).toList();
}
