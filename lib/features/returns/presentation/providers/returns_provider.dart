import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/returns/data/repositories/returns_repository_impl.dart';
import 'package:akhi_lifestyle/features/returns/domain/entities/return_request.dart';
import 'package:akhi_lifestyle/features/returns/domain/repositories/returns_repository.dart';

final returnsRepositoryProvider = Provider<ReturnsRepository>(
  (ref) => ReturnsRepositoryImpl(ref.watch(apiClientProvider)),
);

final returnsProvider = FutureProvider.autoDispose<List<ReturnRequest>>((ref) async {
  if (!ref.watch(isLoggedInProvider)) return const [];
  return ref.watch(returnsRepositoryProvider).list();
});
