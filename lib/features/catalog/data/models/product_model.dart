import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    super.categoryId,
    required super.name,
    required super.slug,
    super.sku,
    super.description,
    required super.price,
    super.compareAtPrice,
    required super.stock,
    super.images,
    super.colors,
    super.freeDeliveryMethods,
  });

  factory ProductModel.fromJson(Map<String, dynamic> j) => ProductModel(
        id: asInt(j['id']),
        categoryId: asIntOrNull(j['category_id']),
        name: asStr(j['name']),
        slug: asStr(j['slug']),
        sku: asStrOrNull(j['sku']),
        description: asStrOrNull(j['description']),
        price: asDouble(j['price']),
        compareAtPrice: asDoubleOrNull(j['compare_at_price']),
        stock: asInt(j['stock']),
        images: asMapList(j['images'])
            .map((e) => ProductImage(
                  id: asInt(e['id']),
                  url: asStr(e['url']),
                  sortOrder: asInt(e['sort_order']),
                ))
            .toList(),
        colors: asMapList(j['colors'])
            .map((e) => ProductColor(
                  id: asInt(e['id']),
                  name: asStr(e['name']),
                  hex: asStrOrNull(e['hex']),
                  stock: asInt(e['stock']),
                  images: asStrList(e['images']),
                ))
            .toList(),
        freeDeliveryMethods: asStrList(j['free_delivery_methods']),
      );

  static List<Product> list(dynamic v) =>
      asMapList(v).map(ProductModel.fromJson).toList();
}
