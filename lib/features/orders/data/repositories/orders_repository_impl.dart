import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/orders/data/models/invoice_model.dart';
import 'package:akhi_lifestyle/features/orders/data/models/order_model.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order_extras.dart';
import 'package:akhi_lifestyle/features/orders/domain/repositories/orders_repository.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  OrdersRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<Order> create(OrderDraft d) async {
    final manual = d.senderNumber != null && d.trxId != null;
    final body = {
      'ship': {
        'name': d.shipName,
        'district': d.district,
        'area': d.area,
        'address': d.address,
      },
      'payment_method': d.paymentMethod,
      'payment': manual
          ? {'sender_number': d.senderNumber, 'trx_id': d.trxId}
          : null,
      'note': d.note,
      'coupon_code': d.couponCode,
    };
    return OrderModel.fromJson(
        asMap(await _api.post('/orders', body: body, auth: true, cart: true)));
  }

  @override
  Future<List<Order>> list() async =>
      asMapList(await _api.get('/orders', auth: true))
          .map(OrderModel.fromJson)
          .toList();

  @override
  Future<Order> detail(String orderNo) async =>
      OrderModel.fromJson(asMap(await _api.get('/orders/$orderNo', auth: true)));

  @override
  Future<Order> cancel(String orderNo) async => OrderModel.fromJson(
      asMap(await _api.post('/orders/$orderNo/cancel', auth: true)));

  @override
  Future<Invoice> invoice(String orderNo) async =>
      invoiceFromJson(await _api.get('/orders/$orderNo/invoice', auth: true));

  @override
  Future<ReorderResult> reorder(String orderNo) async {
    final j = asMap(await _api.post('/orders/$orderNo/reorder',
        auth: true, cart: true));
    return ReorderResult(
        added: asStrList(j['added']), skipped: asStrList(j['skipped']));
  }

  @override
  Future<Order> track(String orderNo, String phone) async =>
      OrderModel.fromJson(asMap(await _api
          .get('/orders/track', query: {'order_no': orderNo, 'phone': phone})));
}
