import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';

CartLine cartLineFromJson(Map<String, dynamic> j) => CartLine(
      productId: asInt(j['product_id']),
      colorId: asInt(j['color_id']),
      colorName: asStrOrNull(j['color_name']),
      colorHex: asStrOrNull(j['color_hex']),
      name: asStr(j['name']),
      slug: asStr(j['slug']),
      sku: asStrOrNull(j['sku']),
      image: asStrOrNull(j['image']),
      unitPrice: asDouble(j['unit_price']),
      quantity: asInt(j['quantity']),
      lineTotal: asDouble(j['line_total']),
      inStock: asBool(j['in_stock'], true),
    );

CartView cartViewFromJson(dynamic raw) {
  final j = asMap(raw);
  return CartView(
    items: asMapList(j['items']).map(cartLineFromJson).toList(),
    subtotal: asDouble(j['subtotal']),
    count: asInt(j['count']),
  );
}

CartSummary cartSummaryFromJson(dynamic raw) {
  final j = asMap(raw);
  final free = asMap(j['free_by_method'])
      .map((k, v) => MapEntry(k, asBool(v)));
  return CartSummary(
    subtotal: asDouble(j['subtotal']),
    discount: asDouble(j['discount']),
    couponError: asStrOrNull(j['coupon_error']),
    couponNote: asStrOrNull(j['coupon_note']),
    freeByMethod: free,
    shippingFee: asDoubleOrNull(j['shipping_fee']),
    total: asDouble(j['total']),
    count: asInt(j['count']),
  );
}
