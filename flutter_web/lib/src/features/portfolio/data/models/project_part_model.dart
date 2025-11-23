import '../../domain/entities/project_part.dart';

class ProjectPartModel extends ProjectPart {
  const ProjectPartModel({
    required super.id,
    required super.projectId,
    super.title,
    super.content,
    super.imageUrl,
    super.linkUrl,
    super.kind,
    required super.orderIndex,
  });

  factory ProjectPartModel.fromJson(Map<String, dynamic> json) {
    return ProjectPartModel(
      id: json['id'] as int,
      projectId: json['project_id'] as int,
      title: json['title'] as String?,
      content: json['content'] as String?,
      imageUrl: json['image_url'] as String?,
      linkUrl: json['link_url'] as String?,
      kind: json['kind'] as String?,
      orderIndex: json['order_index'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'project_id': projectId,
      'title': title,
      'content': content,
      'image_url': imageUrl,
      'link_url': linkUrl,
      'kind': kind,
      'order_index': orderIndex,
    };
  }
}
