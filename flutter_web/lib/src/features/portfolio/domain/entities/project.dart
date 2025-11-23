import 'project_part.dart';

class Project {
  final int id;
  final String profileId;
  final String title;
  final String? subtitle;
  final String? coverImageUrl;
  final int orderIndex;
  final List<ProjectPart> parts;

  const Project({
    required this.id,
    required this.profileId,
    required this.title,
    this.subtitle,
    this.coverImageUrl,
    required this.orderIndex,
    this.parts = const [],
  });

  Project copyWith({
    String? title,
    String? subtitle,
    String? coverImageUrl,
    List<ProjectPart>? parts,
  }) {
    return Project(
      id: id,
      profileId: profileId,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      orderIndex: orderIndex,
      parts: parts ?? this.parts,
    );
  }
}
