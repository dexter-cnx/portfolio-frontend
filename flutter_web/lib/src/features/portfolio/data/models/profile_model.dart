import '../../domain/entities/profile.dart';

class ProfileModel extends Profile {
  const ProfileModel({
    required super.id,
    required super.userId,
    required super.firstName,
    required super.lastName,
    super.about,
    super.avatarUrl,
    super.isFeatured,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      about: json['about'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      isFeatured: json['is_featured'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'about': about,
      'avatar_url': avatarUrl,
      'is_featured': isFeatured,
    };
  }

  /// ใช้ตอนจะอัปเดต profile จาก domain -> data layer
  factory ProfileModel.fromEntity(Profile profile) {
    return ProfileModel(
      id: profile.id,
      userId: profile.userId,
      firstName: profile.firstName,
      lastName: profile.lastName,
      about: profile.about,
      avatarUrl: profile.avatarUrl,
      isFeatured: profile.isFeatured,
    );
  }
}
