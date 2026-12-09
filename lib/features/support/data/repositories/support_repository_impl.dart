import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/support/data/models/support_msg_model.dart';
import 'package:akhi_lifestyle/features/support/domain/entities/support_msg.dart';
import 'package:akhi_lifestyle/features/support/domain/repositories/support_repository.dart';

class SupportRepositoryImpl implements SupportRepository {
  SupportRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<SupportMsg>> list({int after = 0}) async =>
      asMapList(await _api.get('/me/support',
              query: {'after': after > 0 ? after : null}, auth: true))
          .map(SupportMsgModel.fromJson)
          .toList();

  @override
  Future<SupportMsg> send(String text, List<String> images) async =>
      SupportMsgModel.fromJson(asMap(await _api
          .post('/me/support', body: {'text': text, 'images': images}, auth: true)));

  @override
  Future<SupportMsg> edit(int id, String text, List<String> images) async =>
      SupportMsgModel.fromJson(asMap(await _api.put('/me/support/$id',
          body: {'text': text, 'images': images}, auth: true)));

  @override
  Future<String> uploadPhoto(String filePath) async =>
      asStr(asMap(await _api.upload('/me/support/photo', filePath))['url']);

  @override
  Future<Map<String, String>> social() async {
    final j = asMap(await _api.get('/shop/info'));
    return asMap(j['social']).map((k, v) => MapEntry(k, asStr(v)));
  }
}
