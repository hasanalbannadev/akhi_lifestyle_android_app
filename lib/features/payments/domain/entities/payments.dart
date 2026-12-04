class PayAccount {
  const PayAccount({
    required this.key,
    required this.id,
    required this.kind,
    required this.title,
    this.accountNumber,
    this.accountName,
    this.bankName,
    this.branch,
    this.instructions,
    this.deliveryFree = false,
  });

  final String key; // pm_<id>, sent as payment_method
  final int id;
  final String kind; // bkash | nagad | rocket | upay | bank | other
  final String title;
  final String? accountNumber;
  final String? accountName;
  final String? bankName;
  final String? branch;
  final String? instructions;
  final bool deliveryFree;
}

class PaymentOptions {
  const PaymentOptions({
    this.codEnabled = true,
    this.sslEnabled = false,
    this.methods = const [],
  });

  final bool codEnabled;
  final bool sslEnabled;
  final List<PayAccount> methods;

  PayAccount? accountFor(String? key) {
    for (final m in methods) {
      if (m.key == key) return m;
    }
    return null;
  }
}

class PaymentHistoryRow {
  const PaymentHistoryRow({
    required this.orderNo,
    this.invoiceNo,
    this.label,
    required this.method,
    required this.amount,
    required this.status,
    this.trxId,
    required this.createdAt,
  });

  final String orderNo;
  final String? invoiceNo;
  final String? label;
  final String method;
  final double amount;
  final String status;
  final String? trxId;
  final String createdAt;
}
