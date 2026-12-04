class ReturnRequest {
  const ReturnRequest({
    required this.id,
    required this.orderNo,
    this.invoiceNo,
    required this.reason,
    required this.status,
    this.adminNote,
    required this.createdAt,
    this.refundBkash,
    this.courier,
    this.refundAmount,
    this.refundTrx,
    this.refundedAt,
  });

  final int id;
  final String orderNo;
  final String? invoiceNo;
  final String reason;
  final String status; // requested | approved | pickup | received | refunded | rejected
  final String? adminNote;
  final String createdAt;
  final String? refundBkash;
  final String? courier;
  final double? refundAmount;
  final String? refundTrx;
  final String? refundedAt;

  String get displayNo => (invoiceNo != null && invoiceNo!.isNotEmpty) ? invoiceNo! : orderNo;
  bool get canCancel => status == 'requested';
}
