import 'package:akhi_lifestyle/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<OtpSent> sendOtp(String phone);
  Future<AuthToken> verifyOtp(String phone, String code);
  Future<User> me();
  Future<User> updateMe({String? name, String? email, String? avatarUrl});
  Future<String> uploadAvatar(String filePath);
}
