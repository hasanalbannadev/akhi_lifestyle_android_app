class User {
  const User({
    required this.id,
    required this.phone,
    this.name,
    this.email,
    this.avatarUrl,
  });

  final int id;
  final String phone;
  final String? name;
  final String? email;
  final String? avatarUrl;

  String get displayName => (name != null && name!.trim().isNotEmpty) ? name! : phone;
}

class OtpSent {
  const OtpSent({required this.sent, required this.expiresIn, this.debugCode});

  final bool sent;
  final int expiresIn;
  final String? debugCode;
}

class AuthToken {
  const AuthToken({required this.accessToken, required this.phone});

  final String accessToken;
  final String phone;
}
