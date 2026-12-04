class CartLine {
  const CartLine({
    required this.productId,
    this.colorId = 0,
    this.colorName,
    this.colorHex,
    required this.name,
    required this.slug,
    this.sku,
    this.image,
    required this.unitPrice,
    required this.quantity,
    required this.lineTotal,
    this.inStock = true,
  });

  final int productId;
  final int colorId;
  final String? colorName;
  final String? colorHex;
  final String name;
  final String slug;
  final String? sku;
  final String? image;
  final double unitPrice;
  final int quantity;
  final double lineTotal;
  final bool inStock;
}

class CartView {
  const CartView({this.items = const [], this.subtotal = 0, this.count = 0});

  static const empty = CartView();

  final List<CartLine> items;
  final double subtotal;
  final int count;
}

/// Totals for checkout (GET /cart/summary).
class CartSummary {
  const CartSummary({
    required this.subtotal,
    required this.discount,
    this.couponError,
    this.couponNote,
    this.freeByMethod = const {},
    this.shippingFee,
    required this.total,
    required this.count,
  });

  final double subtotal;
  final double discount;
  final String? couponError;
  final String? couponNote;
  final Map<String, bool> freeByMethod;
  final double? shippingFee; // null until a district is chosen
  final double total;
  final int count;
}

class CouponResult {
  const CouponResult({required this.code, required this.discount});

  final String code;
  final double discount;
}
