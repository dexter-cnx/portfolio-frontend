class Experience {
  final int id;
  final String profileId;
  final String company;
  final String position;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? description;
  final int orderIndex;

  const Experience({
    required this.id,
    required this.profileId,
    required this.company,
    required this.position,
    this.startDate,
    this.endDate,
    this.description,
    required this.orderIndex,
  });
}
