import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/payments/data/models/payments_model.dart';
import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';
import 'package:akhi_lifestyle/features/payments/domain/repositories/payments_repository.dart';

class PaymentsRepositoryImpl implements PaymentsRepository {
  PaymentsRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<PaymentOptions> options() async =>
      paymentOptionsFromJson(await _api.get('/payment/options'));

  @override
  Future<String> submitManual(
      String orderNo, String senderNumber, String trxId) async {
    final j = asMap(await _api.post('/payment/manual',
        body: {
          'order_no': orderNo,
          'sender_number': senderNumber,
          'trx_id': trxId,
        },
        auth: true));
    return asStr(j['message'], 'Payment details submitted');
  }

  @override
  Future<String> sslcommerzInit(String orderNo) async {
    final j = asMap(await _api.post('/payment/sslcommerz/init',
        query: {'order_no': orderNo}, auth: true));
    return asStr(j['gateway_url']);
  }

  @override
  Future<List<PaymentHistoryRow>> history() async =>
      asMapList(await _api.get('/payment/history', auth: true))
          .map(paymentHistoryRowFromJson)
          .toList();
}
