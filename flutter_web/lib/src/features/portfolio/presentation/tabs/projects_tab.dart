import 'package:flutter/material.dart';

import '../../domain/entities/project.dart';

class ProjectsTab extends StatelessWidget {
  final String profileId;
  final List<Project> initialProjects;

  const ProjectsTab({
    super.key,
    required this.profileId,
    required this.initialProjects,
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
                'Projects',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: initialProjects.length,
              itemBuilder: (context, index) {
                final project = initialProjects[index];
                return ExpansionTile(
                  title: Text(project.title),
                  subtitle: Text(project.subtitle ?? ''),
                  children: [
                    for (final part in project.parts)
                      ListTile(
                        title: Text(part.title ?? '[Untitled part]'),
                        subtitle: Text(part.content ?? ''),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
