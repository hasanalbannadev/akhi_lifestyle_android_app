import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order_extras.dart';

abstract class OrdersRepository {
  Future<Order> create(OrderDraft draft);
  Future<List<Order>> list();
  Future<Order> detail(String orderNo);
  Future<Order> cancel(String orderNo);
  Future<Invoice> invoice(String orderNo);
  Future<ReorderResult> reorder(String orderNo);

  /// Guest tracking by order number + phone.
  Future<Order> track(String orderNo, String phone);
}
