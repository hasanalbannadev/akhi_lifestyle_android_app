import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/account/data/repositories/address_repository_impl.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/account/domain/repositories/address_repository.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';

final addressRepositoryProvider = Provider<AddressRepository>(
  (ref) => AddressRepositoryImpl(ref.watch(apiClientProvider)),
);

/// Saved addresses (empty for guests). Methods throw [ApiException] on failure.
final addressesProvider =
    AsyncNotifierProvider<AddressesNotifier, List<Address>>(AddressesNotifier.new);

class AddressesNotifier extends AsyncNotifier<List<Address>> {
  AddressRepository get _repo => ref.read(addressRepositoryProvider);

  @override
  Future<List<Address>> build() async {
    if (ref.watch(authProvider).valueOrNull == null) return const [];
    return _repo.list();
  }

  Future<void> refresh() async => state = AsyncData(await _repo.list());

  Future<void> save(Address a) async {
    if (a.id == 0) {
      await _repo.add(a);
    } else {
      await _repo.update(a.id, a);
    }
    await refresh();
  }

  Future<void> delete(int id) async {
    await _repo.delete(id);
    await refresh();
  }

  Future<void> makeDefault(int id) async {
    await _repo.makeDefault(id);
    await refresh();
  }
}
