import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';

PayAccount payAccountFromJson(Map<String, dynamic> j) => PayAccount(
      key: asStr(j['key'], 'pm_${asInt(j['id'])}'),
      id: asInt(j['id']),
      kind: asStr(j['kind'], 'other'),
      title: asStr(j['title']),
      accountNumber: asStrOrNull(j['account_number']),
      accountName: asStrOrNull(j['account_name']),
      bankName: asStrOrNull(j['bank_name']),
      branch: asStrOrNull(j['branch']),
      instructions: asStrOrNull(j['instructions']),
      deliveryFree: asBool(j['delivery_free']),
    );

PaymentOptions paymentOptionsFromJson(dynamic raw) {
  final j = asMap(raw);
  return PaymentOptions(
    codEnabled: asBool(asMap(j['cod'])['enabled'], true),
    sslEnabled: asBool(asMap(j['sslcommerz'])['enabled']),
    methods: asMapList(j['methods']).map(payAccountFromJson).toList(),
  );
}

PaymentHistoryRow paymentHistoryRowFromJson(Map<String, dynamic> j) =>
    PaymentHistoryRow(
      orderNo: asStr(j['order_no']),
      invoiceNo: asStrOrNull(j['invoice_no']),
      label: asStrOrNull(j['label']),
      method: asStr(j['method']),
      amount: asDouble(j['amount']),
      status: asStr(j['status']),
      trxId: asStrOrNull(j['trx_id']),
      createdAt: asStr(j['created_at']),
    );
