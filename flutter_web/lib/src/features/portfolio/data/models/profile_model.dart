import '../../domain/entities/profile.dart';

class ProfileModel extends Profile {
  const ProfileModel({
    required super.id,
    super.userId,
    required super.firstName,
    required super.lastName,
    super.email,
    super.phone,
    super.about,
    super.avatarUrl,
    super.isFeatured,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'].toString(),
      userId: json['user_id'] as String?,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      about: json['about'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      isFeatured: json['is_featured'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'about': about,
      'avatar_url': avatarUrl,
      'is_featured': isFeatured,
    };
  }
}
