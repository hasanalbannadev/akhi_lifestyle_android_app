import 'package:akhi_lifestyle/features/returns/domain/entities/return_request.dart';

abstract class ReturnsRepository {
  Future<List<ReturnRequest>> list();
  Future<void> request(String orderNo, String reason, String refundBkash);
  Future<void> cancel(int id);
}
