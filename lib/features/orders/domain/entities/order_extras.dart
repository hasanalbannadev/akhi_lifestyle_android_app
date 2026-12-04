/// Data needed to place an order (checkout screen -> repository).
class OrderDraft {
  const OrderDraft({
    required this.shipName,
    required this.district,
    this.area,
    required this.address,
    required this.paymentMethod,
    this.senderNumber,
    this.trxId,
    this.note,
    this.couponCode,
  });

  final String shipName;
  final String district;
  final String? area;
  final String address;
  final String paymentMethod; // cod | sslcommerz | pm_<id>
  final String? senderNumber;
  final String? trxId;
  final String? note;
  final String? couponCode;
}

class ReorderResult {
  const ReorderResult({this.added = const [], this.skipped = const []});

  final List<String> added;
  final List<String> skipped;
}

class InvoiceItem {
  const InvoiceItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
    this.productCode,
  });

  final String name;
  final int quantity;
  final double unitPrice;
  final double lineTotal;
  final String? productCode;
}

class Invoice {
  const Invoice({
    required this.invoiceNo,
    required this.date,
    required this.status,
    required this.customerName,
    required this.customerPhone,
    required this.shipTo,
    this.items = const [],
    required this.subtotal,
    required this.discount,
    this.couponCode,
    required this.shippingFee,
    required this.total,
    required this.paymentMethod,
    this.paymentLabel,
    required this.paymentStatus,
    this.courier,
    this.trackingCode,
  });

  final String invoiceNo;
  final String date;
  final String status;
  final String customerName;
  final String customerPhone;
  final String shipTo;
  final List<InvoiceItem> items;
  final double subtotal;
  final double discount;
  final String? couponCode;
  final double shippingFee;
  final double total;
  final String paymentMethod;
  final String? paymentLabel;
  final String paymentStatus;
  final String? courier;
  final String? trackingCode;
}
