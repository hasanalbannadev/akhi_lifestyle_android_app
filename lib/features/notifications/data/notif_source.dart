import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';

const _orderTexts = <String, String>{
  'pending': 'Your order #{n} has been placed',
  'confirmed': 'Your order #{n} is confirmed',
  'processing': 'Your order #{n} is being packed',
  'shipped': 'Your order #{n} is shipped!',
  'delivered': 'Your order #{n} is delivered',
  'cancelled': 'Your order #{n} was cancelled',
  'returned': 'Your order #{n} was returned',
};

const _returnTexts = <String, String>{
  'requested': 'Return request received',
  'approved': 'Return request approved',
  'pickup': 'Return pickup in progress',
  'received': 'Your return was received',
  'rejected': 'Return request rejected',
  'refunded': 'Refund completed',
};

String orderNotifText(String number, String status) =>
    (_orderTexts[status] ??
            'Your order #{n} is ${prettify(status).toLowerCase()}')
        .replaceAll('{n}', number);

String returnNotifText(String status) =>
    _returnTexts[status] ?? 'Return request ${prettify(status).toLowerCase()}';

/// Stable positive int for a notification id (String.hashCode is not
/// guaranteed to match across isolates).
int notifId(String key) {
  var h = 17;
  for (final c in key.codeUnits) {
    h = (h * 31 + c) & 0x3fffffff;
  }
  return h;
}

/// Raw API reads shared by the checker and the in-app list.
class NotifSource {
  static List<Map<String, dynamic>> _rows(dynamic v) =>
      v is Map ? asMapList(v['items'] ?? v['data']) : asMapList(v);

  static Future<List<Map<String, dynamic>>> orders(ApiClient api) async =>
      _rows(await api.get('/orders', auth: true));

  static Future<List<Map<String, dynamic>>> returns(ApiClient api) async =>
      _rows(await api.get('/returns', auth: true));

  static Future<int> supportUnread(ApiClient api) async =>
      asInt(asMap(await api.get('/me/support/unread', auth: true))['count']);

  /// Invoice number when present, else the order number.
  static String number(Map<String, dynamic> row) {
    final inv = asStr(row['invoice_no']);
    return inv.isNotEmpty ? inv : asStr(row['order_no']);
  }
}
