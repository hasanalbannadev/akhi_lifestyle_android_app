import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/returns/data/models/return_model.dart';
import 'package:akhi_lifestyle/features/returns/domain/entities/return_request.dart';
import 'package:akhi_lifestyle/features/returns/domain/repositories/returns_repository.dart';

class ReturnsRepositoryImpl implements ReturnsRepository {
  ReturnsRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<ReturnRequest>> list() async =>
      asMapList(await _api.get('/returns', auth: true)).map(ReturnModel.fromJson).toList();

  @override
  Future<void> request(String orderNo, String reason, String refundBkash) => _api.post(
        '/orders/$orderNo/return',
        body: {'reason': reason, 'refund_bkash': refundBkash},
        auth: true,
      );

  @override
  Future<void> cancel(int id) => _api.post('/returns/$id/cancel', auth: true);
}
