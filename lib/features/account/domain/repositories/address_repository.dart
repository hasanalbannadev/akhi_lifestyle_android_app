import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';

abstract class AddressRepository {
  Future<List<Address>> list();
  Future<Address> add(Address a);
  Future<Address> update(int id, Address a);
  Future<void> delete(int id);
  Future<Address> makeDefault(int id);
}
