import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.id,
    required super.email,
  });


  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      id: json['id']?.toString() ?? '',
      email: json['email'] as String? ?? '',
    );
  }

  // (optional) เผื่ออยากใช้กลับเป็น json
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
    };
  }
}
