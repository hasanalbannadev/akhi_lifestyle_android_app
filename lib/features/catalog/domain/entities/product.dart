class ProductImage {
  const ProductImage({required this.id, required this.url, required this.sortOrder});

  final int id;
  final String url;
  final int sortOrder;
}

class ProductColor {
  const ProductColor({
    required this.id,
    required this.name,
    this.hex,
    required this.stock,
    this.images = const [],
  });

  final int id;
  final String name;
  final String? hex;
  final int stock;
  final List<String> images;
}

class Product {
  const Product({
    required this.id,
    this.categoryId,
    required this.name,
    required this.slug,
    this.sku,
    this.description,
    required this.price,
    this.compareAtPrice,
    required this.stock,
    this.images = const [],
    this.colors = const [],
    this.freeDeliveryMethods = const [],
  });

  final int id;
  final int? categoryId;
  final String name;
  final String slug;
  final String? sku;
  final String? description;
  final double price;
  final double? compareAtPrice;
  final int stock;
  final List<ProductImage> images;
  final List<ProductColor> colors;
  final List<String> freeDeliveryMethods;

  String? get mainImage => images.isEmpty ? null : images.first.url;
  bool get inStock => stock > 0;
}
