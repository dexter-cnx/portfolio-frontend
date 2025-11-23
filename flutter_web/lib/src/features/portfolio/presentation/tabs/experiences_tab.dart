import 'package:flutter/material.dart';

import '../../domain/entities/experience.dart';

class ExperiencesTab extends StatelessWidget {
  final String profileId;
  final List<Experience> initialExperiences;

  const ExperiencesTab({
    super.key,
    required this.profileId,
    required this.initialExperiences,
  });

  @override
  Widget build(BuildContext context) {
    // NOTE: ยังไม่ได้ทำ CRUD เต็ม แค่แสดง list
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Experiences',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: initialExperiences.length,
              itemBuilder: (context, index) {
                final exp = initialExperiences[index];
                return Card(
                  child: ListTile(
                    title: Text('${exp.position} @ ${exp.company}'),
                    subtitle: Text(exp.description ?? ''),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
