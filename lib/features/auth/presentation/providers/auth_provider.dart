import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/network/api_exception.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:akhi_lifestyle/features/auth/domain/entities/user.dart';
import 'package:akhi_lifestyle/features/auth/domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(ref.watch(apiClientProvider)),
);

/// Current customer (null = guest). Everything that needs login watches this.
final authProvider =
    AsyncNotifierProvider<AuthNotifier, User?>(AuthNotifier.new);

final isLoggedInProvider =
    Provider<bool>((ref) => ref.watch(authProvider).valueOrNull != null);

class AuthNotifier extends AsyncNotifier<User?> {
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  Future<User?> build() async {
    final sub = ref
        .read(apiClientProvider)
        .onUnauthorized
        .listen((_) => state = const AsyncData(null));
    ref.onDispose(sub.cancel);

    final token = await ref.read(tokenStorageProvider).read();
    if (token == null || token.isEmpty) return null;
    try {
      return await _repo.me();
    } on ApiException catch (e) {
      if (e.status == 401) {
        await ref.read(tokenStorageProvider).clear();
        return null;
      }
      rethrow;
    }
  }

  Future<OtpSent> sendOtp(String phone) => _repo.sendOtp(phone);

  Future<void> verifyOtp(String phone, String code) async {
    final t = await _repo.verifyOtp(phone, code);
    await ref.read(tokenStorageProvider).write(t.accessToken);
    state = AsyncData(await _repo.me());
  }

  Future<void> logout() async {
    await ref.read(tokenStorageProvider).clear();
    state = const AsyncData(null);
  }

  Future<void> updateProfile({String? name, String? email}) async {
    state = AsyncData(await _repo.updateMe(name: name, email: email));
  }

  Future<void> changeAvatar(String filePath) async {
    final url = await _repo.uploadAvatar(filePath);
    state = AsyncData(await _repo.updateMe(avatarUrl: url));
  }
}
