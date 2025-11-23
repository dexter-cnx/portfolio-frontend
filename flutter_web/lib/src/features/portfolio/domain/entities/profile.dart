class Profile {
  final String id;
  final String? userId;
  final String firstName;
  final String lastName;
  final String? email;
  final String? phone;
  final String? about;
  final String? avatarUrl;
  final bool isFeatured;

  const Profile({
    required this.id,
    this.userId,
    required this.firstName,
    required this.lastName,
    this.email,
    this.phone,
    this.about,
    this.avatarUrl,
    this.isFeatured = false,
  });

  Profile copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? about,
    String? avatarUrl,
    bool? isFeatured,
  }) {
    return Profile(
      id: id,
      userId: userId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      about: about ?? this.about,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }
}
