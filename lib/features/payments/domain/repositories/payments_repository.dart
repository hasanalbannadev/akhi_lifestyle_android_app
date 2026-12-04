import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';

abstract class PaymentsRepository {
  Future<PaymentOptions> options();

  /// Returns the backend message.
  Future<String> submitManual(String orderNo, String senderNumber, String trxId);

  /// Returns the SSLCommerz gateway URL.
  Future<String> sslcommerzInit(String orderNo);

  Future<List<PaymentHistoryRow>> history();
}
