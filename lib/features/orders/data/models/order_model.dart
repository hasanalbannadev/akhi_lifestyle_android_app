import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';

class OrderModel extends Order {
  const OrderModel({
    required super.orderNo,
    super.invoiceNo,
    required super.status,
    required super.paymentMethod,
    super.paymentLabel,
    required super.paymentStatus,
    required super.subtotal,
    required super.shippingFee,
    required super.discount,
    super.couponCode,
    required super.total,
    required super.shipName,
    required super.shipPhone,
    required super.shipDistrict,
    super.shipArea,
    required super.shipAddress,
    super.courier,
    super.trackingCode,
    super.courierStatus,
    super.cancelRequested,
    super.hasReturn,
    required super.createdAt,
    super.items,
  });

  factory OrderModel.fromJson(Map<String, dynamic> j) => OrderModel(
        orderNo: asStr(j['order_no']),
        invoiceNo: asStrOrNull(j['invoice_no']),
        status: asStr(j['status'], 'pending'),
        paymentMethod: asStr(j['payment_method'], 'cod'),
        paymentLabel: asStrOrNull(j['payment_label']),
        paymentStatus: asStr(j['payment_status'], 'unpaid'),
        subtotal: asDouble(j['subtotal']),
        shippingFee: asDouble(j['shipping_fee']),
        discount: asDouble(j['discount']),
        couponCode: asStrOrNull(j['coupon_code']),
        total: asDouble(j['total']),
        shipName: asStr(j['ship_name']),
        shipPhone: asStr(j['ship_phone']),
        shipDistrict: asStr(j['ship_district']),
        shipArea: asStrOrNull(j['ship_area']),
        shipAddress: asStr(j['ship_address']),
        courier: asStrOrNull(j['courier']),
        trackingCode: asStrOrNull(j['tracking_code']),
        courierStatus: asStrOrNull(j['courier_status']),
        cancelRequested: asBool(j['cancel_requested']),
        hasReturn: j['return_info'] != null,
        createdAt: asStr(j['created_at']),
        items: asMapList(j['items'])
            .map((e) => OrderItem(
                  name: asStr(e['name']),
                  productCode: asStrOrNull(e['product_code']),
                  colorName: asStrOrNull(e['color_name']),
                  unitPrice: asDouble(e['unit_price']),
                  quantity: asInt(e['quantity']),
                ))
            .toList(),
      );
}
