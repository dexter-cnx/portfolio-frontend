import '../../domain/entities/project.dart';
import 'project_part_model.dart';

class ProjectModel extends Project {
  const ProjectModel({
    required super.id,
    required super.profileId,
    required super.title,
    super.subtitle,
    super.coverImageUrl,
    required super.orderIndex,
    super.parts = const [],
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    final partsJson = json['parts'] as List<dynamic>? ??
        json['project_parts'] as List<dynamic>? ??
        [];
    return ProjectModel(
      id: json['id'] as int,
      profileId: json['profile_id'].toString(),
      title: json['title'] ?? '',
      subtitle: json['subtitle'] as String?,
      coverImageUrl: json['cover_image_url'] as String?,
      orderIndex: json['order_index'] ?? 0,
      parts: partsJson.map((e) => ProjectPartModel.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profile_id': profileId,
      'title': title,
      'subtitle': subtitle,
      'cover_image_url': coverImageUrl,
      'order_index': orderIndex,
      'project_parts': parts
          .map((e) => (e as ProjectPartModel).toJson())
          .toList(),
    };
  }
}
