import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order_extras.dart';

Invoice invoiceFromJson(dynamic raw) {
  final j = asMap(raw);
  final cust = asMap(j['customer']);
  final ship = asMap(j['ship_to']);
  final area = asStr(ship['area']);
  return Invoice(
    invoiceNo: asStr(j['invoice_no']),
    date: asStr(j['date']),
    status: asStr(j['status']),
    customerName: asStr(cust['name']),
    customerPhone: asStr(cust['phone']),
    shipTo: [
      asStr(ship['address']),
      if (area.isNotEmpty) area,
      asStr(ship['district']),
    ].join(', '),
    items: asMapList(j['items'])
        .map((e) => InvoiceItem(
              name: asStr(e['name']),
              quantity: asInt(e['quantity']),
              unitPrice: asDouble(e['unit_price']),
              lineTotal: asDouble(e['line_total']),
              productCode: asStrOrNull(e['product_code']),
            ))
        .toList(),
    subtotal: asDouble(j['subtotal']),
    discount: asDouble(j['discount']),
    couponCode: asStrOrNull(j['coupon_code']),
    shippingFee: asDouble(j['shipping_fee']),
    total: asDouble(j['total']),
    paymentMethod: asStr(j['payment_method']),
    paymentLabel: asStrOrNull(j['payment_label']),
    paymentStatus: asStr(j['payment_status']),
    courier: asStrOrNull(j['courier']),
    trackingCode: asStrOrNull(j['tracking_code']),
  );
}
