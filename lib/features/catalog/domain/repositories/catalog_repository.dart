import 'package:akhi_lifestyle/core/utils/paged.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/catalog_extras.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/category.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product_query.dart';

abstract class CatalogRepository {
  Future<List<Category>> categories();
  Future<Paged<Product>> products(ProductQuery q);
  Future<Product> product(String slug);
  Future<List<Product>> related(String slug, {int limit = 8});
  Future<List<Product>> newArrivals({int limit = 12});
  Future<List<Product>> bestSellers({int limit = 12});
  Future<List<Suggestion>> suggest(String q);
  Future<ReviewsPage> reviews(String slug, {int page = 1});
  Future<List<DeliveryZone>> zones();
}
