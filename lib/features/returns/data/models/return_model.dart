import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/returns/domain/entities/return_request.dart';

class ReturnModel extends ReturnRequest {
  const ReturnModel({
    required super.id,
    required super.orderNo,
    super.invoiceNo,
    required super.reason,
    required super.status,
    super.adminNote,
    required super.createdAt,
    super.refundBkash,
    super.courier,
    super.refundAmount,
    super.refundTrx,
    super.refundedAt,
  });

  factory ReturnModel.fromJson(Map<String, dynamic> j) => ReturnModel(
        id: asInt(j['id']),
        orderNo: asStr(j['order_no']),
        invoiceNo: asStrOrNull(j['invoice_no']),
        reason: asStr(j['reason']),
        status: asStr(j['status'], 'requested'),
        adminNote: asStrOrNull(j['admin_note']),
        createdAt: asStr(j['created_at']),
        refundBkash: asStrOrNull(j['refund_bkash']),
        courier: asStrOrNull(j['courier']),
        refundAmount: asDoubleOrNull(j['refund_amount']),
        refundTrx: asStrOrNull(j['refund_trx']),
        refundedAt: asStrOrNull(j['refunded_at']),
      );
}
