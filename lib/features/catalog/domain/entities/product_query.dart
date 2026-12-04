/// Filters for GET /products. Value-equal so it can key a provider family.
class ProductQuery {
  const ProductQuery({
    this.q,
    this.category,
    this.minPrice,
    this.maxPrice,
    this.sort = 'new',
    this.page = 1,
    this.pageSize = 20,
  });

  final String? q;
  final String? category;
  final int? minPrice;
  final int? maxPrice;
  final String sort; // new | price_asc | price_desc
  final int page;
  final int pageSize;

  ProductQuery copyWith({
    String? q,
    String? category,
    int? minPrice,
    int? maxPrice,
    bool clearPrice = false,
    String? sort,
    int? page,
    int? pageSize,
  }) =>
      ProductQuery(
        q: q ?? this.q,
        category: category ?? this.category,
        minPrice: clearPrice ? null : (minPrice ?? this.minPrice),
        maxPrice: clearPrice ? null : (maxPrice ?? this.maxPrice),
        sort: sort ?? this.sort,
        page: page ?? this.page,
        pageSize: pageSize ?? this.pageSize,
      );

  Map<String, dynamic> toQuery() => {
        'q': q,
        'category': category,
        'min_price': minPrice,
        'max_price': maxPrice,
        'sort': sort,
        'page': page,
        'page_size': pageSize,
      };

  @override
  bool operator ==(Object other) =>
      other is ProductQuery &&
      other.q == q &&
      other.category == category &&
      other.minPrice == minPrice &&
      other.maxPrice == maxPrice &&
      other.sort == sort &&
      other.page == page &&
      other.pageSize == pageSize;

  @override
  int get hashCode =>
      Object.hash(q, category, minPrice, maxPrice, sort, page, pageSize);
}
