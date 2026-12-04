import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/auth/data/models/user_model.dart';
import 'package:akhi_lifestyle/features/auth/domain/entities/user.dart';
import 'package:akhi_lifestyle/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<OtpSent> sendOtp(String phone) async =>
      otpSentFromJson(asMap(await _api.post('/auth/otp/send', body: {'phone': phone})));

  @override
  Future<AuthToken> verifyOtp(String phone, String code) async => authTokenFromJson(
      asMap(await _api.post('/auth/otp/verify', body: {'phone': phone, 'code': code})));

  @override
  Future<User> me() async =>
      UserModel.fromJson(asMap(await _api.get('/me', auth: true)));

  @override
  Future<User> updateMe({String? name, String? email, String? avatarUrl}) async {
    final body = <String, dynamic>{
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
    };
    return UserModel.fromJson(asMap(await _api.patch('/me', body: body, auth: true)));
  }

  @override
  Future<String> uploadAvatar(String filePath) async =>
      asStr(asMap(await _api.upload('/me/avatar', filePath))['url']);
}
