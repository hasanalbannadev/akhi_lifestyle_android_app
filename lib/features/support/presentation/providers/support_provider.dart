import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/support/data/repositories/support_repository_impl.dart';
import 'package:akhi_lifestyle/features/support/domain/repositories/support_repository.dart';

final supportRepositoryProvider = Provider<SupportRepository>(
  (ref) => SupportRepositoryImpl(ref.watch(apiClientProvider)),
);

/// Shop contact links (messenger / whatsapp / phone ...) from the backend.
final shopSocialProvider = FutureProvider<Map<String, String>>((ref) async {
  try {
    return await ref.watch(supportRepositoryProvider).social();
  } catch (_) {
    return const {};
  }
});
