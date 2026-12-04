import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.phone,
    super.name,
    super.email,
    super.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        id: asInt(j['id']),
        phone: asStr(j['phone']),
        name: asStrOrNull(j['name']),
        email: asStrOrNull(j['email']),
        avatarUrl: asStrOrNull(j['avatar_url']),
      );
}

OtpSent otpSentFromJson(Map<String, dynamic> j) => OtpSent(
      sent: asBool(j['sent'], true),
      expiresIn: asInt(j['expires_in'], 120),
      debugCode: asStrOrNull(j['debug_code']),
    );

AuthToken authTokenFromJson(Map<String, dynamic> j) => AuthToken(
      accessToken: asStr(j['access_token']),
      phone: asStr(j['phone']),
    );
