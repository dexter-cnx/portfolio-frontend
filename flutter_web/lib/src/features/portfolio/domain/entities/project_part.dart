class ProjectPart {
  final int id;
  final int projectId;
  final String? title;
  final String? content;
  final String? imageUrl;
  final String? linkUrl;
  final String? kind;
  final int orderIndex;

  const ProjectPart({
    required this.id,
    required this.projectId,
    this.title,
    this.content,
    this.imageUrl,
    this.linkUrl,
    this.kind,
    required this.orderIndex,
  });
}
