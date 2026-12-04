import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/account/data/models/address_model.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/account/domain/repositories/address_repository.dart';

class AddressRepositoryImpl implements AddressRepository {
  AddressRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<Address>> list() async =>
      asMapList(await _api.get('/me/addresses', auth: true))
          .map(AddressModel.fromJson)
          .toList();

  @override
  Future<Address> add(Address a) async => AddressModel.fromJson(asMap(
      await _api.post('/me/addresses', body: AddressModel.toJson(a), auth: true)));

  @override
  Future<Address> update(int id, Address a) async => AddressModel.fromJson(asMap(
      await _api.put('/me/addresses/$id', body: AddressModel.toJson(a), auth: true)));

  @override
  Future<void> delete(int id) => _api.delete('/me/addresses/$id', auth: true);

  @override
  Future<Address> makeDefault(int id) async => AddressModel.fromJson(
      asMap(await _api.patch('/me/addresses/$id/default', auth: true)));
}
