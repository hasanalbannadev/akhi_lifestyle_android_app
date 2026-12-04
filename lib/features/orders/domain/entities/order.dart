class OrderItem {
  const OrderItem({
    required this.name,
    this.productCode,
    this.colorName,
    required this.unitPrice,
    required this.quantity,
  });

  final String name;
  final String? productCode;
  final String? colorName;
  final double unitPrice;
  final int quantity;

  double get lineTotal => unitPrice * quantity;
}

class Order {
  const Order({
    required this.orderNo,
    this.invoiceNo,
    required this.status,
    required this.paymentMethod,
    this.paymentLabel,
    required this.paymentStatus,
    required this.subtotal,
    required this.shippingFee,
    required this.discount,
    this.couponCode,
    required this.total,
    required this.shipName,
    required this.shipPhone,
    required this.shipDistrict,
    this.shipArea,
    required this.shipAddress,
    this.courier,
    this.trackingCode,
    this.courierStatus,
    this.cancelRequested = false,
    this.hasReturn = false,
    required this.createdAt,
    this.items = const [],
  });

  final String orderNo;
  final String? invoiceNo;
  final String status;
  final String paymentMethod;
  final String? paymentLabel;
  final String paymentStatus;
  final double subtotal;
  final double shippingFee;
  final double discount;
  final String? couponCode;
  final double total;
  final String shipName;
  final String shipPhone;
  final String shipDistrict;
  final String? shipArea;
  final String shipAddress;
  final String? courier;
  final String? trackingCode;
  final String? courierStatus;
  final bool cancelRequested;
  final bool hasReturn;
  final String createdAt;
  final List<OrderItem> items;

  /// Number shown to the customer.
  String get displayNo =>
      (invoiceNo != null && invoiceNo!.isNotEmpty) ? invoiceNo! : orderNo;

  bool get canCancel => status == 'pending' || status == 'confirmed';
  bool get isDelivered => status == 'delivered';
  bool get isClosed => status == 'cancelled' || status == 'returned';
  bool get isManualPay => paymentMethod != 'cod' && paymentMethod != 'sslcommerz';
  bool get needsPayment =>
      paymentStatus == 'unpaid' && paymentMethod != 'cod' && !isClosed;

  String get shipLine =>
      [shipAddress, if (shipArea != null && shipArea!.isNotEmpty) shipArea, shipDistrict]
          .join(', ');
}
